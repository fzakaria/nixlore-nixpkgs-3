From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pcscd: copy reader.conf.d/nixos.conf instead of linking it
Date: Wed, 30 Dec 2026 11:08:13 +0000
Message-ID: <609390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609390
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230110813.8X7qPh_1Thb2LQC2Ubp6pDDUIFynPbLR-8WyzvyEFk4@z>

Since #608014, `/etc/reader.conf.d/nixos.conf` is a symlink, which pcscd skips: readers from `services.pcscd.readerConfigs` (e.g. `services.vsmartcard-vpcd`) are no longer loaded. This breaks `nixosTests.yb` (#609323).

Making the file a copy (`mode = "0444"`) fixes it. The pcsclite test now checks that a reader from `readerConfigs` is loaded.

pcsclite 2.5.4, `src/configfile.l`:

```c
				if (lstat(filename, &st) != 0)
				{
					Log2(PCSC_LOG_DEBUG, "Skipping non statable file: %s",
						direntry->d_name);
					continue;
				}

				if (!S_ISREG(st.st_mode))
				{
					Log2(PCSC_LOG_DEBUG, "Skipping non regular file: %s",
						direntry->d_name);
					continue;
				}
```

cc @flokli @bjornfor

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.pcsclite` (new subtest: fails before, passes after), `nixosTests.yb`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Disclosure: code, test and commit made with Claude Code (Claude Opus 5.5), reviewed and tested by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609390
base-commit: 977a3862930689f2ffab09a43b659511d3b89ae3
