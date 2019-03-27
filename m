From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Wed, 27 Mar 2019 14:30:46 +0000
Message-ID: <58195.rc269591922@nixpkgs.nixlore.dev>
In-Reply-To: <58195.rc269388634@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev> <58195.rc269388634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#discussion_r269591922
X-GitHub-Login: xaverdh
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

That's the crazy way mozillas AutoConfig system works. The actual configuration file is added in the wrapper, but this file (autoconfig.js) has to be there in order for the AutoConfig machinery to do anything at all. Without it, firefox will just ignore the configuration file proper.
The first line tells firefox, that the name of the real configuration file is mozilla.cfg. This also has to be there, because some (enterprise) parties used it as a "lock down" mechanism, to prevent users from renaming it. In the same spirit, the configuration file (mozilla.cfg) is by default expected to be obfuscated by byte shifting. So the second line tells firefox that we use an non-obfuscated config file.
All of this is documented [here](https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig).
