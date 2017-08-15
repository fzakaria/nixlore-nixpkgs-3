From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 15 Aug 2017 19:24:11 +0000
Message-ID: <28029.rc133279731@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc133270171@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc133270171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r133279731
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,32 +1,42 @@
> [...]
>  
> -declare -A hardeningDisableMap
> +declare -A hardeningDisableMap=()
> +declare -A hardeningEnableMap=()
>  
> -# Intentionally word-split in case 'hardeningDisable' is defined in Nix. The
> +# Create table of unsupported flags for this toolchain.
> +for flag in @hardening_unsupported_flags@; do

Hmm, upon further reading, maybe something like:
```bash
if [[ -n "$NIX_DEBUG" ]]; then
    declare -A hardeningDisableMap=()
fi
for flag in @hardening_unsupported_flags@; do
    [[ -n ${hardeningEnableMap[$flag]} ]] || continue
    if [[ -n "$NIX_DEBUG" ]]; then
        hardeningEnableMap[$flag]=1
    fi
    unset hardeningEnableMap[$flag]
done
if [[ -n "$NIX_DEBUG" ]]; then
    // print disabled flags as before
fi
```
Then it is clear that all the logic follows from the whitelist, and the disable map is only used for debugging.
