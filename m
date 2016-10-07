From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Fri, 07 Oct 2016 18:59:52 +0000
Message-ID: <15095.rc82450528@nixpkgs.nixlore.dev>
In-Reply-To: <15095.patch.d1030ef79e9e@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev> <15095.patch.d1030ef79e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#discussion_r82450528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -53,6 +53,27 @@ rec {
> [...]
> +  #     { __unfix__ = «lambda»; extend = «lambda»; foo = "foo"; }
> +  #
> +  #     nix-repl> obj = obj.extend (self: super: { foo = super.foo + " + "; bar = "bar"; foobar = self.foo + self.bar; })
> +  #
> +  #     nix-repl> obj
> +  #     { __unfix__ = «lambda»; bar = "bar"; extend = «lambda»; foo = "foo + "; foobar = "foo + bar"; }
> +  makeExtensible = rattrs:
> +    fix' rattrs // {

I think this can be plain `fix`? Will work either way
