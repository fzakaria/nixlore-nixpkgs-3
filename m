From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: install docs and examples
Date: Fri, 17 Nov 2017 13:09:21 +0000
Message-ID: <31769.rc151680180@nixpkgs.nixlore.dev>
In-Reply-To: <31769.patch.086a54e4b036@nixpkgs.nixlore.dev>
References: <31769@nixpkgs.nixlore.dev> <31769.patch.086a54e4b036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31769#discussion_r151680180
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -30,6 +31,10 @@ in stdenv.mkDerivation rec {
>      stdenv.lib.optional stdenv.isDarwin [ "--with-macosx-keyring" ];
>  
>    postInstall = ''
> +    install -d $out/share/doc/${pname}
> +    install -Dm644 doc/*.example $out/share/doc/${pname}
> +    cp -r scripts/{find_alias,msmtpqueue,msmtpq,set_sendmail} $out/share/doc/${pname}

Should we copy in to a scripts dir?
