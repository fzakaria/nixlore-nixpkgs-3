From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: init at 2.3.0
Date: Fri, 25 Jan 2019 21:51:03 +0000
Message-ID: <54434.rc251147789@nixpkgs.nixlore.dev>
In-Reply-To: <54434.rc249630076@nixpkgs.nixlore.dev>
References: <54434@nixpkgs.nixlore.dev> <54434.rc249630076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54434#discussion_r251147789
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapGAppsHook
> +  '';
> +
> +  outputs = [ "out" "man" ];
> +  doCheck = false; # Unable to run graphical tests

I opened another pull request to enable support for the DJVU format in ImageMagick (#54592).
This change allows all tests to pass.
