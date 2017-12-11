From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 22:12:58 +0000
Message-ID: <32552.rc156215359@nixpkgs.nixlore.dev>
In-Reply-To: <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.patch.f377641daf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r156215359
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -31,7 +31,7 @@ makeWrapper() {
>      local original="$1"
>      local wrapper="$2"
>      shift 2
> -    local flagsBefore
> +    local -a flagsBefore=()

isn't it redundant to have `-a` and `=()`?
