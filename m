From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 45.8.0 -> 52.0
Date: Wed, 05 Apr 2017 19:16:17 +0000
Message-ID: <24623.rc110004114@nixpkgs.nixlore.dev>
In-Reply-To: <24623.patch.ae7b33d21f2e@nixpkgs.nixlore.dev>
References: <24623@nixpkgs.nixlore.dev> <24623.patch.ae7b33d21f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24623#discussion_r110004114
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -116,6 +119,8 @@ stdenv.mkDerivation {
>        stdenv.cc.cc
>      ];
>  
> +  buildInputs = [ makeWrapper gtk3 defaultIconTheme ];

`makeWrapper` should go to `nativeBuildInputs`.
