From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added some vim plugins
Date: Sat, 03 Oct 2015 13:43:21 +0000
Message-ID: <10180.c145249739@nixpkgs.nixlore.dev>
In-Reply-To: <10180@nixpkgs.nixlore.dev>
References: <10180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10180#issuecomment-145249739
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But why indentation in `pkgs/misc/vim-plugins/default.nix` was lost? :(
I mean that:
Was

``` nix
  CSApprox = buildVimPluginFrom2Nix { # created by nix#NixDerivation
    name = "CSApprox-2013-07-26";
    src = fetchgit {
      url = "git://github.com/godlygeek/csapprox";
.....
```

Become

``` nix
  CSApprox = buildVimPluginFrom2Nix { # created by nix#NixDerivation
  name = "CSApprox-2013-07-26";
  src = fetchgit {
    url = "git://github.com/godlygeek/csapprox";
.....
```
