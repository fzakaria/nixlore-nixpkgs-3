From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Wed, 27 Mar 2019 15:09:28 +0000
Message-ID: <58195.rc269613395@nixpkgs.nixlore.dev>
In-Reply-To: <58195.rc269388634@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev> <58195.rc269388634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#discussion_r269613395
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -309,6 +309,13 @@ stdenv.mkDerivation rec {
> [...]
>      # Needed to find Mozilla runtime
>      gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
> +  '' + lib.optionalString (stdenv.isLinux && installAutoConfig) ''
> +    # Prepare for autoconfig
> +    mkdir -p "$out/lib/firefox/defaults/pref"
> +    cat > "$out/lib/firefox/defaults/pref/autoconfig.js" <<EOF
> +      pref("general.config.filename", "mozilla.cfg");
> +      pref("general.config.obscure_value", 0);

Oh wow, can you add this link to the code?
