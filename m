From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 06:19:26 +0000
Message-ID: <75328.rc355278563@nixpkgs.nixlore.dev>
In-Reply-To: <75328.rc355276043@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.rc355276043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355278563
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,207 @@
> [...]
> +    "BUILD_OFFICIAL=1"
> +  ];
> +
> +  doCheck = false;
> +
> +  postInstall = let
> +    desktopItem = makeDesktopItem {
> +      categories = concatStringsSep ";" [

Fixed
