From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Tue, 15 Dec 2026 09:58:42 +0000
Message-ID: <602710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602710
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215095842.9FoknVYAfbVANZnl662aGAoDSaV9tBlQlm768ac8GFE@z>

This PR updates all `fetchFromGitHub` calls and corresponding `github.com/<owner>/<repo>` links in the same location to point directly to canonical repositories instead of redirecting URLs.

**Motivation:**
This avoids silent failures if upstream redirects ever change or disappear, and improves reliability and reproducibility of fetches.

**How:**
Changes were generated using [this script](https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect).

**How to verify:**
You can verify that all modified package sources still build using the following script with a `changed.txt` file containing the changed package list and ./nixpkgs available.

  Verify script
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p parallel

set -u
set -e
set -o pipefail

out="result.txt"
jobs=25

: > "$out"
export out

build_pkg() {
    local pkg="$1"
    local tmp tmptmp status

    tmp=$(mktemp)
    tmptmp=$(mktemp)

    printf '== %s ==\n' "$pkg" > "$tmp"

    if nix-build ./nixpkgs --attr "$pkg".src --check --no-out-link >> "$tmptmp" 2>&1; then
        status=0
        printf 'STATUS: success\n' >> "$tmp"
    else
        status=$?
        cat "$tmptmp" >> "$tmp"
        printf 'STATUS: failed (exit %s)\n' "$status" >> "$tmp"
    fi

    printf '\n' >> "$tmp"

    cat "$tmp"
 
    flock "$out" bash -c 'cat "$1" >> "$2"' _ "$tmp" "$out"

    rm -f "$tmp"
    rm -f "$tmptmp"

    return 0
}

export -f build_pkg

parallel -j "$jobs" --line-buffer build_pkg :::: ./changed.txt
```
  Verify script logs
```
== bumpp ==
STATUS: success

== brogue ==
STATUS: success

== gmap ==
STATUS: success

== above ==
STATUS: success

== coze ==
STATUS: success

== cosmic-ext-ctl ==
STATUS: success

== cosmic-ext-applet-external-monitor-brightness ==
STATUS: success

== enroll ==
STATUS: success

== cosmic-ext-applet-sysinfo ==
STATUS: success

== cosmic-ext-applet-weather ==
STATUS: success

== forecast ==
STATUS: success

== examine ==
STATUS: success

== cosmic-ext-applet-minimon ==
STATUS: success

== cosmic-ext-calculator ==
STATUS: success

== cosmic-ext-tweaks ==
STATUS: success

== deja ==
STATUS: success

== firefox-devtools-mcp ==
STATUS: success

== clash-rs ==
STATUS: success

== dezoomify-rs ==
STATUS: success

== arwen ==
STATUS: success

== quiver-launcher-unwrapped ==
this derivation will be built:
  /nix/store/6vwnicp3sdl4pqr6ingq3kvjjm0splv4-source.drv
error: some outputs of '/nix/store/6vwnicp3sdl4pqr6ingq3kvjjm0splv4-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== fcitx5-vinput ==
STATUS: success

== betaflight-configurator ==
STATUS: success

== homer ==
STATUS: success

== mcontrolcenter ==
STATUS: success

== kubectl-ai ==
STATUS: success

== ni ==
STATUS: success

== gvisor ==
STATUS: success

== mev-boost ==
STATUS: success

== ome_zarr ==
STATUS: success

== ldap-manager ==
STATUS: success

== chuckya ==
STATUS: success

== qdl ==
STATUS: success

== quick-webapps ==
STATUS: success

== brogue-ce ==
STATUS: success

== ntpd-rs ==
STATUS: success

== openshell ==
STATUS: success

== libation ==
STATUS: success

== fcitx5-vinput-lite ==
STATUS: success

== tasks ==
STATUS: success

== rayforge ==
STATUS: success

== python3Packages.django-ical ==
STATUS: success

== yek ==
STATUS: success

== taze ==
STATUS: success

== python3Packages.html-sanitizer ==
STATUS: success

== todoist-cli ==
STATUS: success

== python3Packages.pyduotecno ==
STATUS: success

== python3Packages.django-recurrence ==
STATUS: success

== pyrefly ==
STATUS: success

== python3Packages.iometer ==
STATUS: success

== python3Packages.django-model-utils ==
STATUS: success

== python3Packages.django-embed-video ==
STATUS: success

== watson ==
STATUS: success

== python3Packages.actron-neo-api ==
STATUS: success

== python3Packages.biocommons-seqrepo ==
STATUS: success

== mailcraft ==
STATUS: success

== python3Packages.django-taggit ==
STATUS: success

== python3Packages.th1 ==
STATUS: success

== python3Packages.todoist-api-python ==
STATUS: success

== tclPackages.tcl-fcgi ==
STATUS: success

== python3Packages.wtforms_3_3 ==
STATUS: success

== python3Packages.unicodedata2 ==
STATUS: success

== novalist ==
STATUS: success

== python3Packages.toktok-rs ==
STATUS: success

== python3Packages.raygeo ==
STATUS: success

== sourcegit ==
STATUS: success

== hindsight-api-slim ==
STATUS: success

== hindsight-cli ==
STATUS: success

== sunshine ==
STATUS: success
```
`quiver-launcher-unwrapped` fails `--check` because it is unfree and therefore excluded from the latest nixpkgs evaluation.

  Changed Packages
```
above
arwen
betaflight-configurator
brogue
brogue-ce
bumpp
chuckya
clash-rs
cosmic-ext-applet-external-monitor-brightness
cosmic-ext-applet-minimon
cosmic-ext-applet-sysinfo
cosmic-ext-applet-weather
cosmic-ext-calculator
cosmic-ext-ctl
cosmic-ext-tweaks
coze
deja
dezoomify-rs
enroll
examine
fcitx5-vinput
fcitx5-vinput-lite
firefox-devtools-mcp
forecast
gmap
gvisor
hindsight-api-slim
hindsight-cli
homer
kubectl-ai
ldap-manager
libation
mailcraft
mcontrolcenter
mev-boost
ni
novalist
ntpd-rs
ome_zarr
openshell
pyrefly
qdl
quick-webapps
quiver-launcher-unwrapped
rayforge
sourcegit
sunshine
tasks
taze
todoist-cli
watson
yek
python3Packages.django-ical
python3Packages.html-sanitizer
python3Packages.pyduotecno
python3Packages.django-recurrence
python3Packages.iometer
python3Packages.django-model-utils
python3Packages.django-embed-video
python3Packages.actron-neo-api
python3Packages.biocommons-seqrepo
python3Packages.django-taggit
python3Packages.raygeo
python3Packages.th1
python3Packages.todoist-api-python
python3Packages.toktok-rs
python3Packages.unicodedata2
python3Packages.wtforms_3_3
tclPackages.tcl-fcgi
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602710
base-commit: 47a27d23233fc03d190891522f95de6688f7719e
