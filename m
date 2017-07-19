From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling TLS via `users.ldap` disables peer checking
Date: Wed, 19 Jul 2017 19:34:44 +0000
Message-ID: <27506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27506
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone enables TLS in users.ldap, our module turns off TLS peer checking. This must not be the default behavior, and should be changed ASAP. Not sure if we can apply this to stable or not.

https://github.com/NixOS/nixpkgs/blob/release-17.03/nixos/modules/config/ldap.nix#L20-L23

or pinned for time:

https://github.com/NixOS/nixpkgs/blob/07c44b81c3c50ac55fdde82aa7a761aa6e758fd6/nixos/modules/config/ldap.nix#L20-L23

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27506
