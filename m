From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs custom initialization not working?
Date: Sat, 01 Jun 2019 23:25:11 +0000
Message-ID: <62361.c497985220@nixpkgs.nixlore.dev>
In-Reply-To: <62361@nixpkgs.nixlore.dev>
References: <62361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62361#issuecomment-497985220
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to invoke it like this:

```
nix-shell -p '(import ./emacs-init-as-a-package.nix {})' --run emacs
```

or alternatively:

```
nix run '(import ./emacs-init-as-a-package.nix {})' -c emacs
```

otherwise the nix-shell is for the emacs derivation itself.
