From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 16:07:04 +0000
Message-ID: <33903.rc161804425@nixpkgs.nixlore.dev>
In-Reply-To: <33903.rc161687626@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.rc161687626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161804425
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-generated-packages.nix b/pkgs/top-level/lua-generated-packages.nix
> @@ -0,0 +1,279 @@
> [...]
> +rec {
> +mediator_lua = buildLuaPackage rec {
> +meta={
> +homepage="http://olivinelabs.com/mediator_lua/";
> +license=stdenv.lib.licenses.mit;
> +description="Event handling through channels"; }
> +;
> +src= fetchurl {

`nixfmt` is probably not production ready. I am not aware of any other tool. Usual people write their tools in the same language as their target language. Then the likelihood is high that people, who are using the generator can also contribute back. Otherwise you can use the alignment feature of the `printf` function in bash.
