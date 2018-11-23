From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Fri, 23 Nov 2018 18:38:59 +0000
Message-ID: <49915.rc236005218@nixpkgs.nixlore.dev>
In-Reply-To: <49915.patch.2fd6de33509c@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev> <49915.patch.2fd6de33509c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#discussion_r236005218
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/rspamd/default.nix b/pkgs/servers/mail/rspamd/default.nix
> @@ -16,15 +24,22 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +    "-DENABLE_JEMALLOC=ON"
> +  ] ++ lib.optional withFann "-DENABLE_FANN=ON"
> +    ++ lib.optional withHyperscan "-DENABLE_HYPERSCAN=ON"
> +    ++ lib.optional withGd "-DENABLE_GD=ON";
>  
>    meta = with stdenv.lib; {
>      homepage = https://github.com/vstakhov/rspamd;

Homepage should be https://rspamd.com

And the github repo we fetch from has moved to https://github.com/rspamd/rspamd
