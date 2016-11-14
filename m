From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: init 2.2
Date: Mon, 14 Nov 2016 10:34:24 +0000
Message-ID: <20408.rc87774030@nixpkgs.nixlore.dev>
In-Reply-To: <20408.r8369159@nixpkgs.nixlore.dev>
References: <20408@nixpkgs.nixlore.dev> <20408.r8369159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20408#discussion_r87774030
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity/default.nix b/pkgs/build-support/singularity/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +            rm -rf $out
> +            mkdir disk
> +            mkfs -t ext3 -b 4096 /dev/${vmTools.hd}
> +            mount /dev/${vmTools.hd} disk
> +            cd disk
> +
> +            # Run root script
> +            ${if runAsRoot != null then ''

You can use `lib.optionalString` here:

``` nix
''
  ${lib.optionalString (runAsRoot != null) ''
    string contents
  ''}
''
```
