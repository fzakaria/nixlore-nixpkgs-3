From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Fri, 26 Feb 2021 13:47:40 +0000
Message-ID: <83434.rc583648913@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672686@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r583648913
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  icons = fetchFromGitHub {
> +    owner = "cryptomator";
> +    repo = "cryptomator-linux";
> +    rev = version;
> +    sha256 = "1s6rvkvxmbym5lql8hdyg7av102mvpd11w80f1nbwilqndjskwrd";
> +  };
> +
> +  # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)

This is just a workaround for the lack of proper maven support in nixpkgs. Ideally this would be handled internally by a `buildMavenPackage`
