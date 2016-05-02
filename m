From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kerberos authentication in Firefox does not work because libgssapi_krb5.so.2 is not found
Date: Mon, 02 May 2016 10:09:08 +0000
Message-ID: <15159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15159
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After configuring Kerberos in Firefox, I still cannot log-in with it.
### Steps to reproduce

Install Firefox, configure Kerberos per instructions at https://docs.fedoraproject.org/en-US/Fedora/11/html/Security_Guide/sect-Security_Guide-Single_Sign_on_SSO-Configuring_Firefox_to_use_Kerberos_for_SSO.html and try to log in with Kerberos
## Technical details

As a workaround, open about:config in Firefox and to key `network.negotiate-auth.gsslib` enter value `/nix/store/7fdb4rnw2plcj9pgmpxill73nz4yi956-libkrb5-1.14/lib/libgssapi_krb5.so.2`. Authentication starts working.
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03.526.567b65d (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.03.526.567b65d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15159
