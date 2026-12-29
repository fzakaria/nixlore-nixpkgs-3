From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 17:11:12 +0000
Message-ID: <608946.c8193470018@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#issuecomment-8193470018
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guelakais Started checking your feedback 1by1:

#### 1. YAML writer and format selection

Technical evidence:
- `pkgs.writers.writeYAML` internally delegates to `(pkgs.formats.yaml { }).generate`.
- `pkgs.formats.yaml` currently aliases `yaml_1_1`.
- Both approaches produced identical derivations in the local build experiment.
- The Rancher module also uses the format's `.type` attribute for validating configuration.
Explicitly selecting YAML 1.1 documents an important Kubernetes compatibility requirement. Changing the generator to its convenience wrapper would preserve the current behaviour, while making the selected YAML version implicit.

References:
- [Nixpkgs data writers implementation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/data.nix)
- [YAML format aliases](https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix#L127-L131)
- [Original compatibility issue #605571](https://github.com/NixOS/nixpkgs/issues/605571)
- [Historical commit explaining why the YAML directive caused K3s failures](https://github.com/NixOS/nixpkgs/commit/24720865f562c4b839e246c1e78df97e157afe96)


#### 2. Replacing sed with substituteInPlace

The existing `sed` command removes the YAML version directive exclusively from the first line.

A global substitution introduces a potential data corruption issue. This was reproduced using the following ConfigMap value:

```nix
literal = "Keep %YAML 1.1 in this string";
```

After global substitution:

```nix
literal = "Keep  in this string";
```

The following alternative was successfully built and verified against the original implementation:

```nix
substitute ${format.generate name value} "$out" \
  --replace-fail $'%YAML 1.1\n---\n' $'---\n'
```

Both generated outputs were byte-for-byte identical in the tested cases. This incorporates the preference for Nixpkgs substitution helpers while preserving the tested user data.

One remaining behavioural difference is that `--replace-fail` requires the header to be present.

References:
- [Official Nixpkgs substitution documentation](https://nixos.org/manual/nixpkgs/unstable/#fun-substitute)
- [Substitution implementation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh)
- [Kubernetes YAML decoder](https://github.com/kubernetes/kubernetes/blob/master/staging/src/k8s.io/apimachinery/pkg/util/yaml/decoder.go)


#### 3. Duplicate test fixtures

This is a reasonable improvement.

The common configuration data can be shared between both ConfigMaps. The names, namespaces and individual assertions need to remain distinct because the tests exercise separate deployment paths and must independently detect regressions in each path.


#### 4. Using writeJSON instead of builtins.toJSON



The suggested expression:
```
pkgs.writers.writeJSON manifestData
```

Returns a partially applied function. Interpolating it produces the following evaluation error:
`cannot coerce a function to a string`

The writer requires two arguments:
```
pkgs.writers.writeJSON "expected.json" manifestData
```

Its result is a generated JSON file, which Python must subsequently read.

The original `builtins.toJSON` approach is valid for the existing string-only fixture. Loading JSON from a generated file would also support future fixtures containing booleans and null values.

Current Nixpkgs integration tests use both approaches. Research identified 56 test files using `builtins.toJSON` at the examined revision.

Examples:
- [ACME DNS integration test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/acme/dns01.nix)
- [ACME HTTP integration test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/acme/http01-builtin.nix)
- [Netplan integration test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/netplan.nix)
- [AppArmor integration test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/apparmor/default.nix)
- [Official Nix language documentation](https://nix.dev/manual/nix/2.35/language/builtins.html#builtins-toJSON)


#### 5. Moving Python into a separate file and the general criticism

Inline Python through `testScript` is an established and officially documented NixOS testing pattern.

Moving the existing integration test into a separate Python file could improve editor support. However, the added regression checks are small, and the existing test relies on the NixOS test driver's injected runtime context, including `machine` and `subtest`.

A standalone writePython3 executable would require additional integration with that context.

The relevant question for you, @Guelakais, is which current technical standard requires this structural change, and whether it is necessary for merging the regression fix.

References:
- [Official NixOS testing documentation](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests)
- [NixOS testScript implementation](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/testing/testScript.nix)
- [Nixpkgs guidance on review requests involving minor changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes)
