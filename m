From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg package does not provide gpg program
Date: Sun, 08 Mar 2015 01:28:02 +0000
Message-ID: <6706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6706
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

despite the bash hook suggesting that it should. 

```
[anders@gurney:~] $ gpg
The program ‘gpg’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -i gnupg
  nix-env -i gnupg1compat
[anders@gurney:~] $ nix-env -i gnupg
installing ‘gnupg-2.1.2’
[anders@gurney:~] $ gpg
The program ‘gpg’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -i gnupg
  nix-env -i gnupg1compat
[anders@gurney:~] $ nix-env -e gnupg
uninstalling ‘gnupg-2.1.2’
[anders@gurney:~] $ nix-env -i gnupg1compat
installing ‘gnupg1compat-0’
[anders@gurney:~] $ gpg
gpg: Go ahead and type your message ...
^C
gpg: signal Interrupt caught ... exiting

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6706
