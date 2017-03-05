From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photivo: fix build with lensfun >= 0.3
Date: Sun, 05 Mar 2017 17:38:15 +0000
Message-ID: <23499.rc104318585@nixpkgs.nixlore.dev>
In-Reply-To: <23499.rc104309725@nixpkgs.nixlore.dev>
References: <23499@nixpkgs.nixlore.dev> <23499.rc104309725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23499#discussion_r104318585
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photivo/default.nix b/pkgs/applications/graphics/photivo/default.nix
> @@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0f6y18k7db2ci6xn664zcwm1g1k04sdv7gg1yd5jk41bndjb7z8h";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://www.linuxquestions.org/questions/attachment.php?attachmentid=17287&d=1420577220";

Yeah, I agree. I have force pushed a new version that includes the patch directly. Thanks for the comment!
