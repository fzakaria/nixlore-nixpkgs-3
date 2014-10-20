From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable gnutls by default on pidgin
Date: Mon, 20 Oct 2014 14:07:43 +0000
Message-ID: <4602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4602
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vcunat 

`all-packages.nix` this to define `pidgin`:

```
  pidgin = callPackage ../applications/networking/instant-messengers/pidgin {
    openssl = if config.pidgin.openssl or true then openssl else null;
    gnutls = if config.pidgin.gnutls or false then gnutls else null;
    libgcrypt = if config.pidgin.gnutls or false then libgcrypt else null;
    startupnotification = libstartup_notification;
  };
```

would it make sense to have `config.pidgin.gnutls` be `true` by default for everyone? I don't understand why it is `false` by default

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4602
