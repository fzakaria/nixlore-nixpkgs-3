From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] out-of-tree: init at 1.0.1
Date: Tue, 20 Aug 2019 23:41:25 +0000
Message-ID: <67136.rc315948062@nixpkgs.nixlore.dev>
In-Reply-To: <67136.patch.abf17cb6acb8@nixpkgs.nixlore.dev>
References: <67136@nixpkgs.nixlore.dev> <67136.patch.abf17cb6acb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67136#discussion_r315948062
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/out-of-tree/default.nix b/pkgs/development/tools/out-of-tree/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "out-of-tree kernel {module, exploit} development tool";
> +    homepage = https://out-of-tree.io;
> +    maintainers = [ maintainers.dump_stack ];
> +    license = licenses.agpl3Plus;
> +    platforms = platforms.all;

```suggestion
```

This already gets set to a sensible default in `buildGoPackage`, which includes macos if you're wondering.
