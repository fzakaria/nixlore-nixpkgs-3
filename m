From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: Adding archive.org mirror
Date: Tue, 19 Nov 2019 17:20:03 +0000
Message-ID: <73771.rc348060127@nixpkgs.nixlore.dev>
In-Reply-To: <73771.rc348045878@nixpkgs.nixlore.dev>
References: <73771@nixpkgs.nixlore.dev> <73771.rc348045878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73771#discussion_r348060127
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -59,7 +59,10 @@ let
>    src =
>      if stdenv.hostPlatform.system == "x86_64-linux" then
>        fetchurl {
> -        url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
> +        urls = [
> +          "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
> +          "https://web.archive.org/web/https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
> +        ];

From ToS (https://www.skype.com/en/legal/ios/tos/ relevant section 4):

> For the avoidance of doubt, (a) IT administrators working on behalf of a company may download and install the Skype Software onto personal computers or other devices used by personnel of such company; and (b) you are permitted to use the Software at a university or other educational institution, or at work. Skype reserves all rights not expressly granted to you under these Terms.

Applying not-lawyer-reasoning, apt-mirrors would be at least fine until those terms.
