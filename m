From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draftsight: 2017-SP2 -> 2018-SP2, remove gstreamer
Date: Sun, 06 May 2018 09:23:26 +0000
Message-ID: <40020.rc186284047@nixpkgs.nixlore.dev>
In-Reply-To: <40020.patch.80ea03ee79e6@nixpkgs.nixlore.dev>
References: <40020@nixpkgs.nixlore.dev> <40020.patch.80ea03ee79e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40020#discussion_r186284047
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
> @@ -41,6 +41,37 @@ stdenv.mkDerivation {
> [...]
> +        chmod u+w $lib
> +        patchelf --set-rpath $libPath:\$ORIGIN/../Libraries $lib
> +        echo "Success"
> +      else
> +        echo "Ignoring broken link $lib"
> +      fi
> +    done
> +    # These libraries shouldn't really be here anyway:

A nit: It strikes me that all these paths follow a predictable pattern, is it more robust to use expansion/find here?
