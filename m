From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 15:29:44 +0000
Message-ID: <69131.rc326684071@nixpkgs.nixlore.dev>
In-Reply-To: <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326684071
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -17,7 +17,8 @@ fi
>  # code). The hooks for <hookName> are the shell function or variable
>  # <hookName>, and the values of the shell array ‘<hookName>Hooks’.
>  runHook() {
> -    local oldOpts="$(shopt -po nounset)"
> +    local oldOpts="-u"
> +    shopt -qo nounset || oldOpts="+u"

Hahahaha nice trick. I missed it until @matthewbauer pointed it out.
