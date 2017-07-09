From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moby, linuxkit: init at 2017-07-07, 2017-07-08
Date: Sun, 09 Jul 2017 18:54:18 +0000
Message-ID: <27240.rc126312585@nixpkgs.nixlore.dev>
In-Reply-To: <27240.rc126308789@nixpkgs.nixlore.dev>
References: <27240@nixpkgs.nixlore.dev> <27240.rc126308789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27240#discussion_r126312585
X-GitHub-Login: dtzWill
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

Not sure yet :innocent:, but yes I intentionally didn't add myself as maintainer.
