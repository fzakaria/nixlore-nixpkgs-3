From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: add restartTrigger for my.cnf
Date: Tue, 29 Jan 2019 18:21:03 +0000
Message-ID: <54475.rc251956393@nixpkgs.nixlore.dev>
In-Reply-To: <54475.rc251921517@nixpkgs.nixlore.dev>
References: <54475@nixpkgs.nixlore.dev> <54475.rc251921517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54475#discussion_r251956393
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -249,6 +249,7 @@ in
>  
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ config.environment.etc."my.cnf".source ];

Ah okay, `restartTriggers` (and therefore `X-Restart-Triggers`) is actually NixOS specific and a random commit in nixpkgs actually contains the documentation: 
```
The triggers are just arbitrary strings that are included in the unit
under X-Restart-Triggers.  The idea is that if they change between
reconfigurations, switch-to-configuration will restart the unit
because its store path changed.  This is mostly useful for services
that implicitly depend on generated files in /etc.  Thus you can say

  restartTriggers = [ confFile ];

where ‘confFile’ is the derivation that generated the /etc file in
question.
```

https://github.com/NixOS/nixpkgs/commit/b606165bd9d4c8a1f82160f67bd541f064ed1ddc
