From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error with insecure maven repo
Date: Tue, 28 Jan 2020 10:31:33 +0000
Message-ID: <78702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78702
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When _pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh_ try to retrieve the pom files from Maven is failing because the insecure server was changed to a new domain since 15 January 2020. [Central Repository is Moving to HTTPS](https://blog.sonatype.com/central-repository-moving-to-https)

**To Reproduce**
Steps to reproduce the behavior:
1.  nix-build -A pkgs.mesos

**Expected behavior**
Mesos derivation must be build.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(juan_pablo_gomez): `"nixpkgs-20.03pre207234.ec29bb50bf4"`
 - nixpkgs: `/Users/juan_pablo_gomez/.nix-defexpr/channels/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78702
