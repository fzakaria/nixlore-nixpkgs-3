From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install intellij even though it's present in nixpkgs
Date: Sat, 08 Jul 2017 13:56:27 +0000
Message-ID: <27234.c313857246@nixpkgs.nixlore.dev>
In-Reply-To: <27234@nixpkgs.nixlore.dev>
References: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234#issuecomment-313857246
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems strange, I'm on a slightly newer version but only by few commits so that shouldn't make a difference and the packages are available, would you mind supplying output of:

```
$ nix-env -qaP --arg config {} | grep jetbrains
$ nix-env -qaP --arg config '{ allowUnfree = true; }' | grep jetbrains
```
