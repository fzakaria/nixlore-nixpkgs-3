From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 12:33:04 +0000
Message-ID: <88127.rc427265065@nixpkgs.nixlore.dev>
In-Reply-To: <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev> <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#discussion_r427265065
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -30,35 +30,62 @@
> [...]
> +      echo "DATE=$(date +"%F %T %z" -r $out/NEWS.markdown)" > $out/version.txt
> +    '';
>    };
>  
> +  # we put as little as possible in src.extraPostFetch as it's much easier to
> +  # add to it here without having to fiddle with src.sha256
> +  # only DATE and HASH are absolutely necessary
> +  postPatch = ''

So why not add that `echo DATE` command here is well?
