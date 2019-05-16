From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add hook
Date: Thu, 16 May 2019 15:40:38 +0000
Message-ID: <61553.rc284772953@nixpkgs.nixlore.dev>
In-Reply-To: <61553.patch.f5a65804959b@nixpkgs.nixlore.dev>
References: <61553@nixpkgs.nixlore.dev> <61553.patch.f5a65804959b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61553#discussion_r284772953
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -179,6 +179,15 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
> [...]
> +
> +# Optionally run external hook.
> +if [ -n "${NIX_CC_WRAPPER_HOOK:-}" ]; then
> +    "$NIX_CC_WRAPPER_HOOK" @prog@ \
> +        ${extraBefore+"${extraBefore[@]}"} \
> +        ${params+"${params[@]}"} \
> +        ${extraAfter+"${extraAfter[@]}"}
> +fi

Should compilation still happen when you provide this hook?
