From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: async_generator is missing from our version of aiohttp
Date: Fri, 20 Apr 2018 05:06:53 +0000
Message-ID: <39185.patch.d0a492c78235@nixpkgs.nixlore.dev>
In-Reply-To: <39185@nixpkgs.nixlore.dev>
References: <39185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39185/commits/d0a492c7823569c88336e6b966c93fa411497b87
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0f15b21e4685..7aa5ffd56298 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -13,6 +13,7 @@ let
           inherit version;
           sha256 = "dc5cab081d4b334d0440b019edf24fe1cb138b8114e0e22d2b0661284bc1775f";
         };
+        propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [ super.async_generator ];
       });
       pytest = super.pytest.overridePythonAttrs (oldAttrs: rec {
         version = "3.4.2";
