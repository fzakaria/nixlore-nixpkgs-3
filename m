From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package update required: Datadog-agent
Date: Tue, 12 Jun 2018 12:55:10 +0000
Message-ID: <39808.c396578974@nixpkgs.nixlore.dev>
In-Reply-To: <39808@nixpkgs.nixlore.dev>
References: <39808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39808#issuecomment-396578974
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, diff:

```
diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
index 1038882573b..79a5bca87e7 100644
--- a/pkgs/tools/networking/dd-agent/default.nix
+++ b/pkgs/tools/networking/dd-agent/default.nix
@@ -28,14 +28,14 @@ let
   };
 
 in stdenv.mkDerivation rec {
-  version = "5.11.2";
+  version = "5.24.0";
   name = "dd-agent-${version}";
 
   src = fetchFromGitHub {
     owner  = "datadog";
     repo   = "dd-agent";
     rev    = version;
-    sha256 = "1iqxvgpsqibqw3vk79158l2pnb6y4pjhjp2d6724lm5rpz4825lx";
+    sha256 = "1a1zysawmzlq88igkmbhn2pk35q396z1snczgy6sddazh2dcp78h";
   };
 
   patches = [ ./40103-iostat-fix.patch ];

```
