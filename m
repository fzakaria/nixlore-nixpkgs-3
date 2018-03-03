From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-lint: init at 3.4.20
Date: Sat, 03 Mar 2018 16:00:11 +0000
Message-ID: <36250.rc172020780@nixpkgs.nixlore.dev>
In-Reply-To: <36250.patch.10b1cb28a795@nixpkgs.nixlore.dev>
References: <36250@nixpkgs.nixlore.dev> <36250.patch.10b1cb28a795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36250#discussion_r172020780
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "3.4.20";
> +
> +  src = fetchurl {
> +    url = "https://github.com/willthames/ansible-lint/archive/v3.4.20.tar.gz";
> +    sha256 = "b7fb92f00b9723e3a9624d70b53b60db41426c0ef4fad05ab28c7e4f28a0b6e2";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ pyyaml six ] ++ [ ansible ];

This is going to be interesting, as `ansible` is used here as a module. In order to make this reliably work we should make `ansible` a Python library instead of an application.
