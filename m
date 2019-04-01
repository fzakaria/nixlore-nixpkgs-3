From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 01 Apr 2019 21:24:48 +0000
Message-ID: <43795.c478753775@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-478753775
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 there ought to be a way to bake some extra args directly into cc-wrapper CC @matthewbauer 

But for now you can try wrapping `mkDerivation` to do 
```nix
{
  NIX_CFLAGS_COMPILE = old.NIX_CFLAGS_COMPILE ++ " -ffunction-sections";
}
```
