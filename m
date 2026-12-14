From: "justpranavrs" <justpranavrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tmp: fix misleading documentation in boot.tmp.tmpfsSize
Date: Mon, 14 Dec 2026 17:35:34 +0000
Message-ID: <602404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602404
X-GitHub-Login: justpranavrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173534.N1x3PJYKOCDrZWYQMDIe_Tm-HytAWqQd6AeQOqiIxcQ@z>

## Description
A fix for the documentation for the option description `boot.tmp.tmpfsSize`:
- The previous description for the option stated that `Size of tmpfs in percentage. Percentage is defined by systemd.`
- This was misleading because the option passed the value directly to `tmpfs`'s `size=` mount option.
- According to the documentation of the Linux kernel, it accepts a suffix of `K`, `M` or `G` for `kilo`, `mega` or `giga` and `%` represents the percentage of RAM. A size mentioned without units treats it as bytes. Furthermore, it rounds to a multiple of PAGE_SIZE.
- Here is the kernel documentation for the above snippet: https://www.kernel.org/doc/html/latest/filesystems/tmpfs.html

Below are the terminal outputs for each of the configurations:
- A positive integer
  ```nix
  boot.tmp.tmpfsSize = 40;
  ```
  ```
  nix [ main][!?][⏱ 2s]
  ❯ sudo df -Th /tmp
  Filesystem     Type   Size  Used Avail Use% Mounted on
  tmpfs          tmpfs  4.0K  4.0K     0 100% /tmp
  ```
  - Here it is 4.0K, because that is the size of one page and it doesn't allocate just the 40 bytes.
- A string with no units
  ```nix
  boot.tmp.tmpfsSize = "40";
  ```
  ```
  nix [ main][!?]
  ❯ sudo df -Th /tmp
  Filesystem     Type   Size  Used Avail Use% Mounted on
  tmpfs          tmpfs  4.0K  4.0K     0 100% /tmp
  ```
  - Here it is 4.0K, because that is the size of one page and it doesn't allocate just the 40 bytes.
- A string with a suffix "K", "M" or "G"
  ```nix
  boot.tmp.tmpfsSize = "4G";
  ```
  ```
  ❯ sudo df -Th /tmp
  Filesystem     Type   Size  Used Avail Use% Mounted on
  tmpfs          tmpfs  4.0G  4.0K  4.0G   1% /tmp
  ```
- A string with a "%"
  ```nix
  boot.tmp.tmpfsSize = "40%";
  ```
  ```
  nix [ main][!?]
  ❯ sudo df -Th /tmp
  Filesystem     Type   Size  Used Avail Use% Mounted on
  tmpfs          tmpfs  6.0G  4.0K  6.0G   1% /tmp
  ```
  - It is tested on a system with 16G RAM.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602404
base-commit: a8330cb8f5d1139d081a9e3079219baa05b2502e
