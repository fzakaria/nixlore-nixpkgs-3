From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Tue, 15 Nov 2016 23:25:43 +0000
Message-ID: <20386.rc88137774@nixpkgs.nixlore.dev>
In-Reply-To: <20386.patch.c41b62668de3@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.patch.c41b62668de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r88137774
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12500,6 +12500,28 @@ in {
> [...]
> +      sha256 = "1jhxk5vhxmxxjp3zj526ry521v9inzzl8jqaaf0ma65w6k332ak2";
> +    };
> +
> +    buildInputs = with self; [ nose ];
> +
> +    checkPhase = ''
> +      nosetests
> +    '';

@FRidh hkdf is actually [using nose](https://github.com/casebeer/python-hkdf/blob/master/tox.ini), shouldn't we use it too?

The only issue is that this seems to run 0 tests for some reason..
