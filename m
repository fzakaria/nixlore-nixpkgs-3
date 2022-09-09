From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate packageOverrides?
Date: Fri, 09 Sep 2022 05:27:48 +0000
Message-ID: <43266.c1241513890@nixpkgs.nixlore.dev>
In-Reply-To: <43266@nixpkgs.nixlore.dev>
References: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266#issuecomment-1241513890
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to clarify, should this `config.nix` section
```nix
packageOverrides = pkgs: {
	myPackages = pkgs.buildEnv {
		name = "my-packages";
		paths = [ pkgs.hello ];
	};
};
```
be replaced with
```nix
final: prev: {
	myPackages = prev.buildEnv {
		name = "my-packages";
		paths = [ prev.hello ];
	};
}
```
as an overlay `my-packages.nix`? It seems to work at least.
