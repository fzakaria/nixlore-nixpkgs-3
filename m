From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photivo: fix build with lensfun >= 0.3
Date: Sun, 05 Mar 2017 10:49:06 +0000
Message-ID: <23499.rc104309725@nixpkgs.nixlore.dev>
In-Reply-To: <23499.patch.8c8eb44ef359@nixpkgs.nixlore.dev>
References: <23499@nixpkgs.nixlore.dev> <23499.patch.8c8eb44ef359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23499#discussion_r104309725
X-GitHub-Login: the-kenny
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

I have a feeling that this is better served by including the file in nixpkgs (with a reference to the original source) rather than downloading it from a comment in a forum post.
