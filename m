From: "dummy987654321" <dummy987654321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 10 Jul 2023 09:47:00 +0000
Message-ID: <81460.c1628609558@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1628609558
X-GitHub-Login: dummy987654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a patch :
```
diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index bea980066cd..bf4186f6c31 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -11,6 +11,7 @@ let
         # We output the config section in the upstream-mandated order.
         # Ordering is important due to forward-references not being allowed.
         [ (sec_list_fa "id" nix_def "module") ]
+        ++ map (sec_list_fa "id" nix_def) (filter (hasPrefix "mod-") (attrNames nix_def))
         ++ map (sec_plain nix_def)
           [ "server" "control" ]
         ++ [ (sec_list_fa "target" nix_def "log") ]
```
