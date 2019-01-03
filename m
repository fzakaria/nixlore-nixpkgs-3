From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Thu, 03 Jan 2019 09:05:21 +0000
Message-ID: <40139.c451086664@nixpkgs.nixlore.dev>
In-Reply-To: <40139@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#issuecomment-451086664
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing 0.5s locally, but it sure does add up!

As a workaround for this particular case,
I looked into it a bit and put together this workaround:

https://github.com/dtzWill/nixpkgs/commit/9ed2c64653d4ac45d5978f1926b32c1ebde967c3

LMK if this looks good (dunno if it's any trouble to try it),
if so we can submit a PR with it.

On Wed, 02 Jan 2019 08:15:20 -0800, Profpatsch <notifications@github.com> wrote:
> Profpatsch commented on this pull request.
>
>
>
> >                  return 1
>                  ;;
>          esac
>
> -        content="${content//"$pattern"/$replacement}"
> +        eval "$var"'=${'"$var"'//"$pattern"/"$replacement"}'
>
> To reproduce it, try changing something in `pkgs/development/tools/build-managers/bazel/default.nix` and then run `nix-build -A bazel /path/to/nixpkgs`.
>
> You should see that the substitution of every file takes like half a second, which is a lot for a simple text substitution.
>
> See also https://github.com/NixOS/nixpkgs/pull/35304#issuecomment-445550010, cc @mboes
>
> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/40139#discussion_r244779145Non-text part: text/html
