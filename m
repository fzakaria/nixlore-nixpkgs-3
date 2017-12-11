From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 22:28:44 +0000
Message-ID: <32552.rc156219203@nixpkgs.nixlore.dev>
In-Reply-To: <32552.rc156215359@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev> <32552.rc156215359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#discussion_r156219203
X-GitHub-Login: Ericson2314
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

Yeah. I wanted to get across "it's an array, and it's initialized to the empty array", rather than "just" declaring it with `-a` (never mind that in bash that arrays are always initialized).
