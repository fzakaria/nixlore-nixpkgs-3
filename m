From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `gcompris` educational package
Date: Tue, 20 Mar 2018 08:31:32 +0000
Message-ID: <37377.rc175684666@nixpkgs.nixlore.dev>
In-Reply-To: <37377.rc175672861@nixpkgs.nixlore.dev>
References: <37377@nixpkgs.nixlore.dev> <37377.rc175672861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37377#discussion_r175684666
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcompris/default.nix b/pkgs/games/gcompris/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1i5adxnhig849qxwi3c4v7r84q6agx1zxkd69fh4y7lcmq2qiaza";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = "-DQML_BOX2D_LIBRARY=${qmlbox2d}/${qtbase.qtQmlPrefix}/Box2D.2.0";
> +
> +  nativeBuildInputs = [ cmake makeWrapper ];

I was not aware of the runtime detection of `ninja` by `cmake`. Thank you. Fixed.
