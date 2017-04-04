From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlint: init at 0.1.4
Date: Tue, 04 Apr 2017 22:50:53 +0000
Message-ID: <24631.rc109796970@nixpkgs.nixlore.dev>
In-Reply-To: <24631.patch.e5ebdba49cce@nixpkgs.nixlore.dev>
References: <24631@nixpkgs.nixlore.dev> <24631.patch.e5ebdba49cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24631#discussion_r109796970
X-GitHub-Login: michalrus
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

This doesn’t work… And is pretty awful, but take a look at https://github.com/lfittl/pg_query/blob/master/ext/pg_query/extconf.rb#L8-L11

What do, @Mic92? :-(
