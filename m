From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: Allow multiple args
Date: Thu, 16 May 2019 20:19:35 +0000
Message-ID: <60559.rc284880775@nixpkgs.nixlore.dev>
In-Reply-To: <60559.rc284872588@nixpkgs.nixlore.dev>
References: <60559@nixpkgs.nixlore.dev> <60559.rc284872588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60559#discussion_r284880775
X-GitHub-Login: JohnAZoidberg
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

What about we check if there are no arguments supplied in line 43?
```bash
  if [ $# -eq 0 ]; then
      echo "No arguments supplied to patchShebangs" >&2
      return 3141592  # Not sure which return code is best, maybe just 1
  fi
```
