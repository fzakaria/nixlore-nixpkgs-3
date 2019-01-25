From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kconfiglib: init at 10.36.0
Date: Fri, 25 Jan 2019 06:02:16 +0000
Message-ID: <54537.rc250874976@nixpkgs.nixlore.dev>
In-Reply-To: <54537.rc250624227@nixpkgs.nixlore.dev>
References: <54537@nixpkgs.nixlore.dev> <54537.rc250624227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54537#discussion_r250874976
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Kconfiglib/default.nix b/pkgs/development/python-modules/Kconfiglib/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ulfalizer";
> +    repo = "Kconfiglib";
> +    rev = "v${version}";
> +    sha256 = "0dzdak70ss56n68qssxi9fi9b55y36wj3xiph5y7dw7dbjqax9fi";
> +  };
> +
> +  doCheck = false;

tests expect to be run from an out of tree folder. Then I got scared it would lead me to a whole lot of trouble with kernel interactions. I might have a look at this in a future update.
