From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] arm-frc-linux-gnueabi-gcc: init at 4.9.4
Date: Sun, 02 Apr 2017 23:00:47 +0000
Message-ID: <24578.rc109322931@nixpkgs.nixlore.dev>
In-Reply-To: <24578.patch.7bd45a5f5e29@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev> <24578.patch.7bd45a5f5e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578#discussion_r109322931
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    sha256 = "6c11d292cd01b294f9f84c9a59c230d80e9e4a47e5c6355f046bb36d4f358092";
> +  };
> +
> +  patches =
> +  [
> +    ./minorSOname.patch
> +    ./no-nested-deprecated-warnings.patch
> +    ./format-error-fix.patch

An alternative would have been to just disable format warnings `hardeningDisable = [ "format" ];` as the patch is relatively big. But I have no strong opinion here.
