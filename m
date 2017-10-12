From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmsxx and pykms: init at 2017-10-03
Date: Thu, 12 Oct 2017 08:43:16 +0000
Message-ID: <30167.rc144226503@nixpkgs.nixlore.dev>
In-Reply-To: <30167.patch.9087f56b3266@nixpkgs.nixlore.dev>
References: <30167@nixpkgs.nixlore.dev> <30167.patch.9087f56b3266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30167#discussion_r144226503
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pythonPath = [ ];
> +  passthru.python = python;
> +
> +  meta = with stdenv.lib; {
> +    description = "C++11 library, utilities and python bindings for Linux kernel mode setting";
> +    homepage = https://github.com/tomba/kmsxx;
> +    license = licenses.mpl20;
> +    maintainers = [ maintainers.gnidorah ];

nitpack alert: ```maintainers = with maintainers; [ gnidorah ];```
