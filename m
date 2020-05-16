From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sat, 16 May 2020 20:59:05 +0000
Message-ID: <87928.rc426190762@nixpkgs.nixlore.dev>
In-Reply-To: <87928.rc426179853@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.rc426179853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r426190762
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/htmlbeautifier/default.nix b/pkgs/development/web/htmlbeautifier/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "htmlbeautifier";
> +  gemfile = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;
> +  exes = [ "htmlbeautifier" ];
> +
> +  # toString prevents the update script from being copied into the nix store
> +  passthru.updateScript = toString ./update;

I think cocoapods' update script is a just a bit "non-trivial" because it also handles a Gemfile-beta file for as far as I can see.

Can you try:

```nix
  passthru.updateScript = bundlerUpdateScript "htmlbeautifier";
```

You should be able to check if this works with:

```sh
nix-shell maintainers/scripts/update.nix --argstr package htmlbeautifier
```

See https://nixos.org/nixpkgs/manual/#var-passthru-updateScript
