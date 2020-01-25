From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Sat, 25 Jan 2020 07:33:23 +0000
Message-ID: <67226.rc370919699@nixpkgs.nixlore.dev>
In-Reply-To: <67226.patch.6e1acb024ce5@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev> <67226.patch.6e1acb024ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#discussion_r370919699
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftformat/default.nix b/pkgs/development/tools/swiftformat/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +# and available in the expected place. The values of buildSymlinks,
> +# sandboxProfile, and hydraPlatforms are copied pretty directly from the MacVim
> +# derivation, which is also impure.
> +
> +let
> +  buildSymlinks = runCommand "swiftformat-build-symlinks" {} ''
> +    mkdir -p $out/bin
> +    ln -s /usr/bin/xcodebuild $out/bin

Do we actually need this? You're not invoking some Makefile that references `xcodebuild` or anything like that, you're just invoking `xcodebuild` directly in `buildPhase`, so I would imagine you could just invoke `/usr/bin/xcodebuild` instead.
