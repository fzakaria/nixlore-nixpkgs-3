From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsndfile: backport fix for CVE-2025-52194
Date: Fri, 01 Jan 2027 13:19:36 +0000
Message-ID: <610146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610146
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101131936.GI9pu14jRxqv4gJgQxy5xWved_1AELyEdX3zmGyLMs4@z>

Backport [`7ff854d1`](https://github.com/libsndfile/libsndfile/commit/7ff854d1e0bd9a751a9ff52ed980c62afced91fe) since it's been [merged for 5 months upstream](https://github.com/libsndfile/libsndfile/pull/1147) with [no release](https://github.com/libsndfile/libsndfile/releases).

[CVE-2025-52194](https://www.cve.org/CVERecord?id=CVE-2025-52194) · [CISA-ADP · CVSS v3.1 **7.5 (High)**](https://github.com/CVEProject/cvelistV5/blob/main/cves/2025/52xxx/CVE-2025-52194.json#L72-L119) · [libsndfile 1.2.2](https://github.com/libsndfile/libsndfile/releases/tag/1.2.2)

[**Expected rebuild**](https://github.com/NixOS/nixpkgs/actions/runs/53144131535?pr=610146) · Linux **10,334** · Darwin **4,388**

We're not sure if it's appropriate to merge for this per [community practices](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds), but personally we believe it's reasonable given the CVSS and continued vulnerable state with no release in sight.

- [ircam: use psf_lrintf when reading samplerate](https://github.com/libsndfile/libsndfile/commit/7ff854d1e0bd9a751a9ff52ed980c62afced91fe) · [libsndfile/libsndfile#1147](https://github.com/libsndfile/libsndfile/pull/1147) (2026-08-01)
- [libsndfile/libsndfile#1082](https://github.com/libsndfile/libsndfile/issues/1082#issuecomment-6442050313)

`Assisted-by: Codex (GPT-6)`

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`c4761e97a7a1`, `6d6703a72b9a`)
  - [x] i686-linux (`6d6703a72b9a`)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nixfmt --check pkgs/by-name/li/libsndfile/package.nix`
  - [x] [`ircam-tests`](https://github.com/libsndfile/libsndfile/blob/1.2.2/tests/test_wrapper.sh.in#L232-L237) (x86_64-linux)
  - [x] `sndfile-info` · IRCAM (44100, 44100.75, 2³¹, +∞, NaN)
  - [x] `sndfile-info` · `-fsanitize=float-cast-overflow -fsanitize-undefined-trap-on-error` (x86_64-linux)
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610146
base-commit: bb5080cdff252f19117ae66d06d43a2b7a56cad0
