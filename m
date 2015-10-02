From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot enable Quassel service due to renamed dependency
Date: Fri, 02 Oct 2015 04:33:32 +0000
Message-ID: <10175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10175
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So sorry if this is NixOS and should be reported else where. Please let me know if this is the case.

I can no longer enable the Quassel service via the NixOS option `services.quassel.enable = true;` as one of the dependencies have been renamed or something I think. I am getting this error:

```
error: attribute ‘quasselDaemon_qt5’ missing, at /nix/store/aaj1k56gqaqr8dlmgfahxbs7l3953g29-nixos-16.03pre69762.e916273/nixos/nixpkgs/nixos/modules/services/networking/quassel.nix:6:13
```

Which refers to this line:

```
quassel = pkgs.quasselDaemon_qt5;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10175
