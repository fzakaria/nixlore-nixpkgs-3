From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel-remote service: init
Date: Sat, 19 Dec 2026 19:39:54 +0000
Message-ID: <604770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604770
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add module for [`bazel-remote`](https://search.nixos.org/packages?channel=unstable&query=bazel#show=bazel-remote).

This introduces `services.bazel-remote`. It has basic options and leaves `extraArgs` to support further configuration of service flags,

```nix
services = {
  bazel-remote = {
    enable = true;

    # package = pkgs.bazel-remote;

    # user = "bazel-remote";
    # group = "bazel-remote";

    # openFirewall = true;

    # dataDir = "/var/cache/bazel-remote";

    # fileHandleLimit = 40000;

    # maxSize = 20; # 20G

    # httpAddress = "0.0.0.0";
    # httpPort = 8080;

    # grpcAddress = "0.0.0.0";
    # grpcPort = 9092;

    # extraArgs = [
    #   "--zstd_implementation=cgo"
    #   "--enable_endpoint_metrics"
    #   "--s3.endpoint=storage.example.com"
    #   "--s3.bucket=builds"
    # ];
  };
};
```


Package maintainers:
- @avdv
- @groodt
- @boltzmannrain


## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  - Used chat.deepseek.com to sketch the initial files and figure out wiring
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604770
base-commit: 87cf3eef1f9d85041ef17a2918c95b2564493696
