From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: init at 0.17.8
Date: Thu, 24 Nov 2016 22:38:10 +0000
Message-ID: <20635.rc89550208@nixpkgs.nixlore.dev>
In-Reply-To: <20635.patch.baea57c378d1@nixpkgs.nixlore.dev>
References: <20635@nixpkgs.nixlore.dev> <20635.patch.baea57c378d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20635#discussion_r89550208
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -112,47 +112,40 @@ let
> [...]
>            find "$packageDir" -type d -print0 | xargs -0 chmod u+x
>            chmod -R u+w "$packageDir"
> -
> +          
>            # Move the extracted tarball into the output folder
>            mv "$packageDir" "$DIR/${packageName}"
>        elif [ -d "${src}" ]
>        then

The comment says that `strippedName` would be set on older nixpkgs, implying that it is *unset* in newer versions (and so must be set). Is that not the case?
