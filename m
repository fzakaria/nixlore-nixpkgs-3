From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Tue, 05 May 2020 17:48:52 +0000
Message-ID: <60339.c624208021@nixpkgs.nixlore.dev>
In-Reply-To: <60339@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#issuecomment-624208021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work if you set e.g. `publicKeyFile = ./path/to/public-key`. The initial error can be fixed with
```diff
diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index daf10e8284e..6b023b5e41f 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -268,7 +268,7 @@ let
       keyToUnitName = replaceChars
         [ "/" "-"    " "     "+"     "="      ]
         [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];
-      peerName = if peer.publicKey != null then peer.publicKey else peer.publicKeyFile;
+      peerName = if peer.publicKey != null then peer.publicKey else builtins.unsafeDiscardStringContext peer.publicKeyFile;
       publicKeyArg = if peer.publicKey != null then peer.publicKey else "\"$(cat ${peer.publicKeyFile})\"";
       unitName = keyToUnitName peerName;
       psk =
@@ -445,7 +445,7 @@ in
           ];
           peerAssertions = builtins.concatLists (map (peer:
             let
-              peerName = if peer.publicKey != null then peer.publicKey else peer.publicKeyFile;
+              peerName = if peer.publicKey != null then peer.publicKey else builtins.unsafeDiscardStringContext peer.publicKeyFile;
             in
             [
               {
```

But then there's the problem that if both `publicKey` and `publicKeyFile` are null, the assertion isn't triggered because the `peerName` gets evaluated before that, which fails when both are `null`.
