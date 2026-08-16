From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 16:10:54 +0000
Message-ID: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161054.IdqRpWHZHekExSzJujgrGgcoAm5SWlOrar9bNFrR04g@z>

Adds `lib.optionToDoc` and `lib.optionToDoc'` to export evaluated Nix module options as a standard JSON Schema (Draft 2020-12).

Also refactors `optionAttrSetToDocList'` to share traversal logic (`foldOptionSet`) and option item extraction (`optionToDocItem`).

### Motivation

`lib.optionAttrSetToDocList` produces a flat list of doc items, requiring downstream tools (IDEs, web configuration forms, validators) to reconstruct option trees and invent ad-hoc schema mappings. `lib.optionToDoc` emits a standard JSON Schema tree while preserving Nix option metadata.

Motivating use cases:
1. **Input validation ("write schemas")**: Validating user-provided module configuration inputs before evaluation without requiring options that have defaults.
2. **Evaluated config / state reflection ("read schemas")**: Representing the full evaluated configuration tree where all evaluated options are marked as present.
3. **Editor & Web UI tooling**: Providing a canonical Draft 2020-12 tree directly from `nixpkgs/lib` so web form renderers (e.g. JSONForms / `nix-module-form`), LSPs, and VS Code settings schemas don't have to parse flat doc lists.

Prior art: builds upon ideas from [Clan's `lib/jsonschema`](https://git.clan.lol/clan/clan-core/src/branch/main/lib/jsonschema) (by @hsjobeki and @hgl) and [Fediversity's `module-schema`](https://git.fediversity.eu/fediversity/module-schema).

### Overview

- **Draft 2020-12 schema**: Emits standard schema constructs (`properties`, `items`, `additionalProperties`, `anyOf`, `enum`).
- **Cycle detection**: Handles recursive types via `"$ref": "#/$defs/<name>"` with definitions hoisted to the root `"$defs"`.
- **Mode selection (`optionToDoc'`)**:
  - `mode = "input"` (default): Only options without `default` or `defaultText` are in `required` ("write schema").
  - `mode = "output"`: All evaluated options are in `required` ("read schema").
- **OpenAPI & JSON Schema Extensions (`xExtensions ? true`)**:
  - By default (`xExtensions = true`), Nix-specific non-standard JSON Schema fields are prefixed with `x-` (`x-nixType`, `x-defaultText`, `x-declarations`, `x-internal`, `x-visible`, etc.) adhering to OpenAPI and strict JSON Schema extension conventions used by `module-schema` / `nix-module-form`.
  - Pass `xExtensions = false` to retain bare names (`nixType`, `defaultText`, `declarations`).
  - Standard Draft 2020-12 keywords remain standard (`type`, `properties`, `required`, `description`, `default`, `readOnly`).
- **Submodules & Freeform Types**: Submodule objects default to `additionalProperties = false` unless a `freeformType` is defined, which is mapped to `additionalProperties`.
- **Union flattening**: Nested `either` / `anyOf` branches are flattened into a single `anyOf` list.

### Example
```nix
lib.optionToDoc (lib.evalModules {
  modules = [
    ({ lib, ... }: {
      options.services.server = {
        host = lib.mkOption {
          type = lib.types.str;
          description = "Server hostname (no default, required in input mode).";
        };
        port = lib.mkOption {
          type = lib.types.port;
          default = 80;
          description = "Listen port.";
        };
        tags = lib.mkOption {
          type = lib.types.nullOr (lib.types.listOf lib.types.str);
          default = null;
          description = "Optional server tags.";
        };
        settings = lib.mkOption {
          type = lib.types.submodule {
            freeformType = lib.types.attrsOf lib.types.str;
            options.level = lib.mkOption {
              type = lib.types.enum [ "debug" "info" ];
              default = "info";
            };
          };
          default = { };
        };
        extraConfig = lib.mkOption {
          type = lib.types.json;
          default = null;
          description = "Recursive JSON config.";
        };
      };
    })
  ];
}).options
```
Output:
```json
{
  "$defs": {
    "JSON value": {
      "anyOf": [
        { "type": "null" },
        { "type": "boolean" },
        { "type": "integer" },
        { "type": "number" },
        { "type": "string" },
        {
          "additionalProperties": {
            "$ref": "#/$defs/JSON value"
          },
          "type": "object"
        },
        {
          "items": {
            "$ref": "#/$defs/JSON value"
          },
          "type": "array"
        }
      ]
    }
  },
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "properties": {
    "services": {
      "type": "object",
      "properties": {
        "server": {
          "type": "object",
          "properties": {
            "extraConfig": {
              "$ref": "#/$defs/JSON value",
              "default": null,
              "description": "Recursive JSON config.",
              "readOnly": false,
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "null" },
              "x-internal": false,
              "x-nixType": "JSON value",
              "x-visible": true
            },
            "host": {
              "description": "Server hostname (no default, required in input mode).",
              "readOnly": false,
              "type": "string",
              "x-declarations": [],
              "x-internal": false,
              "x-nixType": "string",
              "x-visible": true
            },
            "port": {
              "default": 80,
              "description": "Listen port.",
              "maximum": 65535,
              "minimum": 0,
              "readOnly": false,
              "type": "integer",
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "80" },
              "x-internal": false,
              "x-nixType": "16 bit unsigned integer; between 0 and 65535 (both inclusive)",
              "x-visible": true
            },
            "settings": {
              "additionalProperties": { "type": "string" },
              "default": {},
              "properties": {
                "level": {
                  "default": "info",
                  "enum": [ "debug", "info" ],
                  "readOnly": false,
                  "type": "string",
                  "x-declarations": [],
                  "x-defaultText": { "_type": "literalExpression", "text": "\"info\"" },
                  "x-internal": false,
                  "x-nixType": "one of \"debug\", \"info\"",
                  "x-visible": true
                }
              },
              "readOnly": false,
              "type": "object",
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "{ }" },
              "x-internal": false,
              "x-nixType": "open submodule of attribute set of string",
              "x-visible": true
            },
            "tags": {
              "anyOf": [
                { "type": "null" },
                { "items": { "type": "string" }, "type": "array" }
              ],
              "default": null,
              "description": "Optional server tags.",
              "readOnly": false,
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "null" },
              "x-internal": false,
              "x-nixType": "null or (list of string)",
              "x-visible": true
            }
          },
          "required": [ "host" ]
        }
      }
    }
  }
}
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality (`lib/tests/misc.nix`, `lib/tests/modules.sh`).
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage] ([run report](https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-6882845895)).
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553364
base-commit: a07bc8844b291ac5aa201eb0e9affa93eb9d0768
