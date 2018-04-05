From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TimescaleDB-0.9.1 fails on NixOS 17.09 with PostgreSQL10
Date: Thu, 05 Apr 2018 15:29:56 +0000
Message-ID: <38469.c378976658@nixpkgs.nixlore.dev>
In-Reply-To: <38469@nixpkgs.nixlore.dev>
References: <38469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38469#issuecomment-378976658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

again untested:

```diff
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 0dcbfe2e47a..884a9a64395 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -16,7 +16,7 @@ let
       postBuild =
         ''
           mkdir -p $out/bin
-          rm $out/bin/{pg_config,postgres,pg_ctl}
+          rm -f $out/bin/{pg_config,postgres,pg_ctl}
           cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}
           wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
         '';
```
