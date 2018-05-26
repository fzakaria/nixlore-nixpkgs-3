From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav: init at 2.0.0-rc2; betaflight: 3.2.3 -> 3.4.0-rc4
Date: Sat, 26 May 2018 18:11:10 +0000
Message-ID: <40978.rc191055465@nixpkgs.nixlore.dev>
In-Reply-To: <40978.rc191049895@nixpkgs.nixlore.dev>
References: <40978@nixpkgs.nixlore.dev> <40978.rc191049895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40978#discussion_r191055465
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/stm32/betaflight/default.nix b/pkgs/development/misc/stm32/betaflight/default.nix
> @@ -21,8 +19,8 @@ in stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "betaflight";
>      repo = "betaflight";
> -    rev = "v${version}";
> -    sha256 = "0vbjyxfjxgpaiiwvj5bscrlfikzp3wnxpmc4sxcz5yw5mwb9g428";
> +    rev = "041362614bac4aaed4c0e4cc163a1ba99139dfdc";

I didn't notice it was being used there. I looked into it some, but it doesn't look like there is a better solution than what you have, unless `leaveDotGit` works here. It looks like `leaveDotGit` has some issues of its own though https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-148918815
