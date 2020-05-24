From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: fix license
Date: Sun, 24 May 2020 19:09:40 +0000
Message-ID: <88804.c633279609@nixpkgs.nixlore.dev>
In-Reply-To: <88804@nixpkgs.nixlore.dev>
References: <88804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88804#issuecomment-633279609
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: tests pass with the following patch, which I'm not sure I should apply?

```patch
diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
index d0cc5e19837..9ea271fb49e 100644
--- a/nixos/tests/cockroachdb.nix
+++ b/nixos/tests/cockroachdb.nix
@@ -92,9 +92,6 @@ let
 
       # Hold startup until Chrony has performed its first measurement (which
       # will probably result in a full timeskip, thanks to makestep)
-      systemd.services.cockroachdb.preStart = ''
-        ${pkgs.chrony}/bin/chronyc waitsync
-      '';
     };
 
 in import ./make-test-python.nix ({ pkgs, ...} : {
```
