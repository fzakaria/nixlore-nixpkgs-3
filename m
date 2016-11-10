From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:50:54 +0000
Message-ID: <16540.rc87396569@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87329243@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87329243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87396569
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Librpcsvc/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Librpcsvc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "";
> +    maintainers = with maintainers; [ matthewbauer ];
> +    platforms   = platforms.darwin;
> +    license     = licenses.apsl20;
> +  };

Yeah, definitely. I'd just remove the attribute rather than set it to an empty string though.
