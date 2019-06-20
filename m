From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoneminder doesn't start mysql
Date: Thu, 20 Jun 2019 11:18:08 +0000
Message-ID: <63152.c503986389@nixpkgs.nixlore.dev>
In-Reply-To: <63152@nixpkgs.nixlore.dev>
References: <63152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63152#issuecomment-503986389
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I typically do:
```
 	    services.mysql = mkIf cfg.database.createLocally {
		      enable = true;
		      package = mkDefault pkgs.mariadb;
		      ensureDatabases = [ cfg.database.name ];
		      ensureUsers = [
		        { name = cfg.database.user;
		          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
		        }
		      ];
		    };
```
