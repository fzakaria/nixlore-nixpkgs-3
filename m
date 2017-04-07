From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlint: init at 0.1.4
Date: Fri, 07 Apr 2017 09:57:53 +0000
Message-ID: <24631.rc110356007@nixpkgs.nixlore.dev>
In-Reply-To: <24631.rc109796970@nixpkgs.nixlore.dev>
References: <24631@nixpkgs.nixlore.dev> <24631.rc109796970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24631#discussion_r110356007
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

Oh, OK! I’ll look at this over the weekend.

What would we do, though, if we had two projects with each depending on a _different_ version of `pg_query`? We could depend only on _one_ version of `libpg_query` in this override, right? What then?
