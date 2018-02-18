From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 09:10:43 +0000
Message-ID: <35083.rc168944404@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.1051cc3fd346@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.1051cc3fd346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +     --set PATH $PATH:${nodejs}/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://developer.pebble.com/sdk;
> +    description = "SDK to build applications for the Pebble smartwatch";
> +
> +    license = https://developer.pebble.com/legal/sdk-license/;

This should probably be `licenses.unfree`, shouldn't it?
You can put the URL in a comment.
