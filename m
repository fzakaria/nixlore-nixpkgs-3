From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Sat, 19 Nov 2016 15:52:32 +0000
Message-ID: <20386.rc88781793@nixpkgs.nixlore.dev>
In-Reply-To: <20386.rc88137774@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.rc88137774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r88781793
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

@FRidh any chance you could take a look at this?

In case my previous message wasn't clear: all tests succeed, but `nosetests` for hkdf runs 0 of them.
