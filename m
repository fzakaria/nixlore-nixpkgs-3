From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at A55 and 0.27.0
Date: Tue, 26 Mar 2019 14:22:59 +0000
Message-ID: <57034.rc269128439@nixpkgs.nixlore.dev>
In-Reply-To: <57034.rc268920142@nixpkgs.nixlore.dev>
References: <57034@nixpkgs.nixlore.dev> <57034.rc268920142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57034#discussion_r269128439
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/common.nix b/pkgs/tools/system/uefitool/common.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "UEFI firmware image viewer and editor";
> +    homepage = https://github.com/LongSoft/uefitool;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ ajs124 ];
> +    platforms = platforms.all;

#45963 use a quite different approach to building the project. I opted for simply executing the build script upstream distributes, which does support darwin.
Although looking at the script, seems like it manually checks for qt and tries to download it, if it doesn't exist, so it probably won't work.
Ok, I'll mark it and add a comment.
