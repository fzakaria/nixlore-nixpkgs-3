From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.emacs.enable = true is underspecified
Date: Mon, 13 Feb 2017 11:23:52 +0000
Message-ID: <22734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22734
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation (man configuration.nix) for the following item is so vague it cannot possibly receive another implementation. 
```
       services.emacs.enable
           Whether to enable a user service for the Emacs daemon. Use emacsclient to connect to the daemon. If true, services.emacs.install is considered true, whatever
           its value.
```

This leads to such issues as the one I am currently seeing where user `sddm` is running an emacs daemon too. Is that supposed to happen or not? I don't think so. 
```
sddm     25959  0.0  0.0 339924 15488 ?        Ssl  12:18   0:00 /nix/store/jvx14cl2ml7g8h5w531qhrjak684achm-emacs-24.5/bin/emacs --daemon
foo      25972  0.1  0.1 341656 19716 ?        Ssl  12:18   0:00 /nix/store/jvx14cl2ml7g8h5w531qhrjak684achm-emacs-24.5/bin/emacs --daemon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22734
