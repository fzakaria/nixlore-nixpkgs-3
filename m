From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atlassian-jira: Drop postgres requirement and fix capitalization
Date: Thu, 22 Oct 2020 11:02:09 +0000
Message-ID: <82486.rc510071771@nixpkgs.nixlore.dev>
In-Reply-To: <82486.rc399644397@nixpkgs.nixlore.dev>
References: <82486@nixpkgs.nixlore.dev> <82486.rc399644397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82486#discussion_r510071771
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlassian/jira.nix b/nixos/modules/services/web-apps/atlassian/jira.nix
> @@ -170,7 +170,6 @@ in
>        description = "Atlassian Jira";
>  
>        wantedBy = [ "multi-user.target" ];
> -      requires = [ "postgresql.service" ];

Instead of `cfg` this should be `config`.
