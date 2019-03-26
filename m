From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at A55 and 0.27.0
Date: Tue, 26 Mar 2019 02:09:52 +0000
Message-ID: <57034.rc268920142@nixpkgs.nixlore.dev>
In-Reply-To: <57034.patch.65a2c708e796@nixpkgs.nixlore.dev>
References: <57034@nixpkgs.nixlore.dev> <57034.patch.65a2c708e796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57034#discussion_r268920142
X-GitHub-Login: matthewbauer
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

Should just be linux only i think: https://github.com/NixOS/nixpkgs/pull/45963#issuecomment-435219043
