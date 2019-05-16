From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: Allow multiple args
Date: Thu, 16 May 2019 19:56:38 +0000
Message-ID: <60559.rc284872588@nixpkgs.nixlore.dev>
In-Reply-To: <60559.patch.7c3d7521f0d3@nixpkgs.nixlore.dev>
References: <60559@nixpkgs.nixlore.dev> <60559.patch.7c3d7521f0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60559#discussion_r284872588
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -95,7 +94,7 @@ patchShebangs() {
>                  rm "$timestamp"
>              fi
>          fi
> -    done < <(find "$dir" -type f -perm -0100 -print0)
> +    done < <(find "$@" -type f -perm -0100 -print0)

This change, combined with the removal of line 43, means the function will fail clumsily if no arguments are passed to it. But considering that the old version silently and surprisingly ignores nonexistent files, this could be considered an improvement. ;) However, since it's a change in behavior, might it cause build failures? Should we let them happen? (Serious question.)
