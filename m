From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlint: init at 0.1.4
Date: Fri, 07 Apr 2017 09:40:08 +0000
Message-ID: <24631.rc110352983@nixpkgs.nixlore.dev>
In-Reply-To: <24631.rc109796970@nixpkgs.nixlore.dev>
References: <24631@nixpkgs.nixlore.dev> <24631.rc109796970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24631#discussion_r110352983
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -129,6 +129,12 @@ in
>      ];
>    };
>  
> +  pg_query = attrs: {
> +    postPatch = ''
> +      ln -s ${libpg_query}/lib ${libpg_query.name}

the gem version in your project does not match the version on github: https://github.com/lfittl/pg_query/blob/v0.9.2/ext/pg_query/extconf.rb

It uses a different version of libpg_query. And also expects the header.
