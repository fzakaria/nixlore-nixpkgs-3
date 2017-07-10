From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moby, linuxkit: init at 2017-07-07, 2017-07-08
Date: Mon, 10 Jul 2017 10:13:46 +0000
Message-ID: <27240.rc126382569@nixpkgs.nixlore.dev>
In-Reply-To: <27240.rc126308789@nixpkgs.nixlore.dev>
References: <27240@nixpkgs.nixlore.dev> <27240.rc126308789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27240#discussion_r126382569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    buildFlagsArray+=("-ldflags" "-X main.GitCommit=${builtins.substring 0 7 rev} -X main.Version=0.0.0")
> +  '';
> +
> +  meta = {
> +    description = "A toolkit for building secure, portable and lean operating systems for containers";
> +    license = lib.licenses.asl20;
> +    homepage = https://github.com/linuxkit/linuxkit;
> +    platforms = lib.platforms.unix;

Looks pretty straight-forward. I don't expect it will require a lot of maintenance but incrementing a version number.
