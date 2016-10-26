From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Wed, 26 Oct 2016 10:33:39 +0000
Message-ID: <19833.rc85094022@nixpkgs.nixlore.dev>
In-Reply-To: <19833.patch.a22c990e3300@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.patch.a22c990e3300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r85094022
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload/default.nix b/pkgs/applications/networking/pyload/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    #optional packages
> +    #TODO add Send2Trash
> +    #TODO package the other optional ones, see homepage
> +    pycrypto feedparser pyqt4
> +  ]));
> +in
> +stdenv.mkDerivation rec {
> +  version = "stable";

According to the Nixpkgs guidelines `stable` is not a version. I suggest you use the latest release.
