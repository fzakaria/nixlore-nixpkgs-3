From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Sun, 05 Mar 2017 17:50:49 +0000
Message-ID: <23511.rc104318896@nixpkgs.nixlore.dev>
In-Reply-To: <23511.patch.47af8cee5192@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev> <23511.patch.47af8cee5192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#discussion_r104318896
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -19,98 +19,98 @@
> [...]
>          fi
>      done
> 
>      # Note: extraFlagsArray is an array containing additional flags
>      # that may be set by --run actions.
> -    echo exec ${argv0:+-a $argv0} "$original" \
> -         $flagsBefore '"${extraFlagsArray[@]}"' '"$@"' >> $wrapper
> +    echo exec ${argv0:+-a \"$argv0\"} \"$original\" \

Maybe also add tests for non-trivial lines like these.
