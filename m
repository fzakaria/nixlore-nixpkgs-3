From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Thu, 27 Sep 2018 03:54:32 +0000
Message-ID: <47408.rc220787009@nixpkgs.nixlore.dev>
In-Reply-To: <47408.rc220718012@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev> <47408.rc220718012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#discussion_r220787009
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/vtable-dumper/default.nix b/pkgs/development/tools/misc/vtable-dumper/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildPhase = ''
> +    make prefix=$out all
> +  '';
> +
> +  installPhase = ''
> +    make prefix=$out install
> +  '';
> +

Updated in all 3 packages (along with the meta improvement).  Looks a lot nicer now and I learned a new trick with the `makeFlags`; thanks @orivej!

`abi-dumper` still needs a `preBuild = "mkdir -p $out";`, since the `Makefile` shells out to `perl` to do its install and will fail if the install dir does not exist, but for the other ones I could delete everything and make it much cleaner.
