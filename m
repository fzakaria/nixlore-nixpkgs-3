From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsigsegv: add enableSigbusFix option (fix bug related to old kernels)
Date: Sat, 26 Aug 2017 10:08:44 +0000
Message-ID: <28536.rc135386215@nixpkgs.nixlore.dev>
In-Reply-To: <28536.patch.633d44fcd276@nixpkgs.nixlore.dev>
References: <28536@nixpkgs.nixlore.dev> <28536.patch.633d44fcd276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536#discussion_r135386215
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsigsegv/2.5.nix b/pkgs/development/libraries/libsigsegv/2.5.nix
> @@ -7,6 +9,8 @@ stdenv.mkDerivation rec {
>      url = "mirror://gnu/libsigsegv/${name}.tar.gz";
>      sha256 = "0fvcsq9msi63vrbpvks6mqkrnls5cfy6bzww063sqhk2h49vsyyg";
>    };
> +  
> +  patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else [ ];

`if p then [ x ] else [ ]` is `stdenv.lib.optional p x`.
