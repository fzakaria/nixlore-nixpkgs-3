From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: 3.3.02 -> 3.4.00
Date: Thu, 08 Aug 2019 19:36:12 +0000
Message-ID: <64285.rc312208714@nixpkgs.nixlore.dev>
In-Reply-To: <64285.patch.8dec5e6224c8@nixpkgs.nixlore.dev>
References: <64285@nixpkgs.nixlore.dev> <64285.patch.8dec5e6224c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64285#discussion_r312208714
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -37,11 +41,52 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $dir
>      done
>    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An interactive spell-checking program for Unix";
> +    homepage = "https://www.cs.hmc.edu/~geoff/ispell.html";
> +    license = ''

Unfortunately the type of `meta` attributes is not formally specified, but `license` is generally expected to be an attrset of the form used in `lib/licenses.nix`. We have the catchall `free` license with the name "Unspecified free software license". I think it would be fine to apply it here (since the license is clearly free but custom) and provide a link to the full license in a comment. Alternatively you could come up with your own attrset and set the "url" appropriately (but you'd need to come up with a name for the license).
