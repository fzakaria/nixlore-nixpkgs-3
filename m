From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Tue, 13 Aug 2019 16:49:28 +0000
Message-ID: <65399.c520915488@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-520915488
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated [the manual](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt) to show how to do this. I was uncomfortable demonstrating what _not_ to do, but since you asked, the import line of packages should look like this:

```.nix
{ qtbase, qtdeclarative }: /* et cetera */
```

and not like this:

```.nix
{ qt5 }: /* or qt59, qt512, or anything else like that */
```

Therefore, your `buildInputs` should look like this:

```.nix
{
  buildInputs = [ qtbase ];
}
```

and not like this:

```.nix
{
  buildInputs = [ qt5.qtbase ];
}
```
