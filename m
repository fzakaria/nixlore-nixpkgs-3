From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 16:10:54 +0000
Message-ID: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161054.iKE90aisYrvqsr1j-x39sNgt5SrU8nWE1E9cYBDyspY@z>

Goal: give `nixpkgs/lib` a Draft 2020-12 tree counterpart to `optionAttrSetToDocList` so tools do not have to reconstruct trees from flat lists or each maintain their own basic Nix-to-JSON-Schema mapping.

Adds `lib.optionToDoc` and `lib.optionToDoc'` to export evaluated Nix module options as a JSON Schema (Draft 2020-12) tree, as a hierarchical counterpart to `lib.optionAttrSetToDocList`.

Also extracts `optionToDocItem` and `foldOptionSet` so `optionAttrSetToDocList'` shares the same traversal and option extraction logic without changing its output.

Builds on ideas from [Clan's `lib/jsonschema`](https://git.clan.lol/clan/clan-core/src/branch/main/lib/jsonschema) (@hsjobeki, @hgl) and [Fediversity's `module-schema`](https://git.fediversity.eu/fediversity/module-schema) (@KiaraGrouwstra).

What it does:
- emits Draft 2020-12 JSON Schema (`type`, `properties`, `items`, `additionalProperties`, `anyOf`, `oneOf`, `enum`, `required`, `default`, `examples`, `description`, `$ref`, `$defs`)
- handles recursive types (like `lib.types.json`) via RFC 6901 percent-encoded `#/$defs/<hash8>-<description>` pointers (matching `/nix/store/` naming, deduplicating shared recursive types like `lib.types.json` without collisions)
- supports `mode = "input"` (default: options without defaults in `required`, `coercedTo` accepts both types) and `mode = "output"` (all evaluated options in `required`, `coercedTo` resolves to `finalType`)
- prefixes Nix-specific metadata (`x-nixType`, `x-defaultText`, `x-example`, `x-declarations`, `x-internal`, `x-visible`, `x-readOnly`, `x-relatedPackages`) with `x-` by default (`xExtensions = true`, following OpenAPI extension conventions); pass `xExtensions = false` for bare names

Known limitations / scope:
- traverses static option declarations via `type.getSubOptions` (like `optionAttrSetToDocList`), not `valueMeta`, so dynamic options declared inside submodule `config` definitions or runtime `mkIf` requiredness are not reflected
- emits all options including `internal = true` and `visible = false`/`"transparent"` (only sub-option traversal is skipped when `visible` is `false` or `"shallow"`); filtering is left to downstream consumers via `x-internal`/`x-visible`
- `default` and `examples` only include JSON-serializable values (stricter reading of `SHOULD`/`RECOMMENDED`); non-JSON values, `literalExpression`, and `literalMD` remain in `x-defaultText`/`x-example`
- does not merge/reconcile `*Of` branches beyond flattening nested `anyOf` and simplifying simple primitive `nullOr` to `type = [ t "null" ]`
- does not hardcode numeric `minimum`/`maximum` bounds since `lib/types.nix` does not expose `.min`/`.max` on types like `ints.between`
- non-JSON Nix types like `package`/`path` map to `string` as a best-effort fallback (`functionTo` is left unconstrained `{}`)

Example:
```nix
lib.optionToDoc (lib.evalModules {
  modules = [
    ({ lib, ... }: {
      options.services.server = {
        host = lib.mkOption {
          type = lib.types.str;
          description = "Server hostname.";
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
Output
```json
{
  "$defs": {
    "54b7944f-JSON value": {
      "anyOf": [
        { "type": "null" },
        { "type": "boolean" },
        { "type": "integer" },
        { "type": "number" },
        { "type": "string" },
        {
          "additionalProperties": { "$ref": "#/$defs/54b7944f-JSON%20value" },
          "type": "object"
        },
        {
          "items": { "$ref": "#/$defs/54b7944f-JSON%20value" },
          "type": "array"
        }
      ]
    }
  },
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "properties": {
    "services": {
      "properties": {
        "server": {
          "properties": {
            "extraConfig": {
              "$ref": "#/$defs/54b7944f-JSON%20value",
              "default": null,
              "description": "Recursive JSON config.",
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "null" },
              "x-internal": false,
              "x-nixType": "JSON value",
              "x-readOnly": false,
              "x-visible": true
            },
            "host": {
              "description": "Server hostname.",
              "type": "string",
              "x-declarations": [],
              "x-internal": false,
              "x-nixType": "string",
              "x-readOnly": false,
              "x-visible": true
            },
            "port": {
              "default": 80,
              "description": "Listen port.",
              "type": "integer",
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "80" },
              "x-internal": false,
              "x-nixType": "16 bit unsigned integer; between 0 and 65535 (both inclusive)",
              "x-readOnly": false,
              "x-visible": true
            },
            "settings": {
              "additionalProperties": { "type": "string" },
              "default": {},
              "properties": {
                "level": {
                  "default": "info",
                  "enum": [ "debug", "info" ],
                  "type": "string",
                  "x-declarations": [],
                  "x-defaultText": { "_type": "literalExpression", "text": "\"info\"" },
                  "x-internal": false,
                  "x-nixType": "one of \"debug\", \"info\"",
                  "x-readOnly": false,
                  "x-visible": true
                }
              },
              "type": "object",
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "{ }" },
              "x-internal": false,
              "x-nixType": "open submodule of attribute set of string",
              "x-readOnly": false,
              "x-visible": true
            },
            "tags": {
              "anyOf": [
                { "type": "null" },
                { "items": { "type": "string" }, "type": "array" }
              ],
              "default": null,
              "description": "Optional server tags.",
              "x-declarations": [],
              "x-defaultText": { "_type": "literalExpression", "text": "null" },
              "x-internal": false,
              "x-nixType": "null or (list of string)",
              "x-readOnly": false,
              "x-visible": true
            }
          },
          "required": [ "host" ],
          "type": "object"
        }
      },
      "type": "object"
    }
  },
  "type": "object"
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality (`lib/tests/misc.nix`, `lib/tests/modules.sh`).
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
base-commit: 7407b9cfd1f2cade76d01672691dd1d0b775c905
