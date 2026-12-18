From: "DmitryShchegolev" <DmitryShchegolev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sssd: enable GDM PAM extensions support
Date: Fri, 18 Dec 2026 12:43:07 +0000
Message-ID: <604197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604197
X-GitHub-Login: DmitryShchegolev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218124307.HcLrVvZLoUWaWa6Hl0wCNNPxuXYKfMVn5X5h-YUnJIg@z>

Add gdm to buildInputs and expose its headers via NIX_CFLAGS_COMPILE so configure detects both gdm-pam-extensions and gdm/gdm-custom-json-pam-extension.h (HAVE_GDM_CUSTOM_JSON_PAM_EXTENSION). Without this, pam_sss.so compiles auth_selection_conversation_gdm() as an ENOTSUP stub and GDM switchable authentication (gdm-switchable-auth with pam_json_services) cannot perform the custom JSON auth-mechanisms dialog.

The verification build was successful:
make[1]: Leaving directory '/build/source/src/tools/analyzer'
/nix/store/91nz9a7l7bz6qb97rq5pqrz22xcrbr5s-sssd-2.13.2
dmitry@vld:~/projects/nixpkgs$ nix log ./result | grep -E "checking for (GDM_PAM_EXTENSIONS|gdm/gdm-custom-json-pam-extension\.h)"
checking for GDM_PAM_EXTENSIONS... yes
checking for gdm/gdm-custom-json-pam-extension.h... yes

Overlay SSSD with these modifications successfully communicates with GDM via JSON in gdm-switchable-auth mode.
It tested on ldap user backend and smartcard or password authentification.

cat /etc/sssd/sssd.conf
[sssd]
services = nss, pam, ifp
domains = ldap

[domain/ldap]
debug_level = 6
id_provider = ldap
auth_provider = ldap
chpass_provider = ldap
access_provider = permit
sudo_provider = none
local_auth_policy = enable:smartcard
ldap_uri = ldapi://%2Frun%2Fopenldap%2Fldapi
ldap_sasl_mech = EXTERNAL
ldap_id_use_start_tls = False
....
[pam]
debug_level = 9
pam_cert_auth = True
pam_cert_db_path = /etc/ssl/certs/ca-certificates.crt
pam_cert_verification = no_ocsp
pam_p11_allowed_services = +gdm-smartcard, +sudo, +login
pam_json_services = gdm-switchable-auth
p11_child_timeout = 30
...

The final build does not depend on GDM libraries:
dmitry@vld:~/projects/nixpkgs$ nix --extra-experimental-features 'nix-command flakes' why-depends ./result .#gdm
'/nix/store/91nz9a7l7bz6qb97rq5pqrz22xcrbr5s-sssd-2.13.2' does not depend on 'git+file:///home/dmitry/projects/nixpkgs?shallow=1#gdm'
This is a compile-time dependency on headers.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Via overlay on test server infrastructure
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604197
base-commit: b60df52833dacac5d8b4cbcca016dd4b091f3701
