From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Sun, 08 Apr 2018 21:40:12 +0000
Message-ID: <38522.c379584931@nixpkgs.nixlore.dev>
In-Reply-To: <38522@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#issuecomment-379584931
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed other options for modifying the `lib` argument with @nbp on #nixos and the best thing we could come up with is to use `evalModules` `specialArgs` argument, see https://gist.github.com/Infinisil/aa97115ccec082ad192088b17b92f011#gistcomment-2427130. While  specialArgs overriding normal arguments like `config`, `options` and `lib` doesn't really look like intended behaviour, it's what makes this work. While it's not as nice as the extensible lib, I'd almost be okay with using this instead. I really don't want all modules not in nixpkgs to have to use
```nix
{ lib, myLib, ... }:
with lib;
with myLib;
```
