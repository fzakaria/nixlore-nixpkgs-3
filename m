From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Fri, 13 Jul 2018 18:48:43 +0000
Message-ID: <43397.rc202441654@nixpkgs.nixlore.dev>
In-Reply-To: <43397.patch.eca17c4a7f36@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev> <43397.patch.eca17c4a7f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#discussion_r202441654
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Google's i18n library for parsing and using phone numbers";
> +    license = stdenv.lib.licenses.asl20;
> +  };
> +
> +  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out cpp";

I think you should be able to leave this out & move it to cmakeFlags.
