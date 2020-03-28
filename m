From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atlassian-jira: Drop postgres requirement and fix capitalization
Date: Sat, 28 Mar 2020 10:05:07 +0000
Message-ID: <82486.rc399644397@nixpkgs.nixlore.dev>
In-Reply-To: <82486.patch.5f26f5cb0c43@nixpkgs.nixlore.dev>
References: <82486@nixpkgs.nixlore.dev> <82486.patch.5f26f5cb0c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82486#discussion_r399644397
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlassian/jira.nix b/nixos/modules/services/web-apps/atlassian/jira.nix
> @@ -170,7 +170,6 @@ in
>        description = "Atlassian Jira";
>  
>        wantedBy = [ "multi-user.target" ];
> -      requires = [ "postgresql.service" ];

```
       requires = mkIf cfg.services.postgresql.enable [ "postgresql.service" ];
```
