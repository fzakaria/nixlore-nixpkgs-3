From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 14:02:06 +0000
Message-ID: <38642.c379762812@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379762812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809

> Fails to build for me

Weird. Could you try adding `LC_ALL = "en_US.UTF-8";` to the expression and `glibcLocales` to `nativeBuildInputs`? It often fixes various encoding related errors.

> How do I install this so that the guake binary appears in $HOME/.nix-profile/bin?

I would use

```bash
cd nixpkgs
nix-env -f . -iA guake
```
