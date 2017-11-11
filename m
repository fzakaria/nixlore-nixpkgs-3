From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Sat, 11 Nov 2017 15:53:16 +0000
Message-ID: <22789.rc150386537@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r150386537
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    sha1 = "cf1e078a6c1b52b81891e67b9b6b2a6d3436e98d";
> +  };
> +
> +  nativeBuildInputs = [
> +    pythonPackages.wrapPython jre rhino lesscpy automake autoconf gettext
> +  ];
> +
> +  pythonInputs = with pythonPackages; [

this can go in the let expression
