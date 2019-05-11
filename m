From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bettercap: 2.11 -> 2.24
Date: Sat, 11 May 2019 15:35:59 +0000
Message-ID: <61215.rc283101118@nixpkgs.nixlore.dev>
In-Reply-To: <61215.patch.2e684bae7ecb@nixpkgs.nixlore.dev>
References: <61215@nixpkgs.nixlore.dev> <61215.patch.2e684bae7ecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61215#discussion_r283101118
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bettercap/default.nix b/pkgs/tools/security/bettercap/default.nix
> @@ -1,20 +1,20 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "08hd7hk0jllfhdiky1f5pfsvl1x0bkgv1p4z9qvsksdg9a7qjznw";
> +    sha256 = "1f8bzxbcyf0bpyqj6hz4l8dp5xknnb537xy9y5skcznp03i44h55";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libpcap libnfnetlink libnetfilter_queue ];
> +  buildInputs = [ libpcap libnfnetlink libnetfilter_queue libusb ];

`libusb1` rather
(judging from the other PR it may not need the compat API)
