From: "Casey Ransom" <casey@dailykos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] datdog-agent: broken on darwin
Date: Mon, 16 Sep 2019 18:55:45 +0000
Message-ID: <68933.patch.a9198921e6ab@nixpkgs.nixlore.dev>
In-Reply-To: <68933@nixpkgs.nixlore.dev>
References: <68933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68933/commits/a9198921e6abc732cff7709c94d723ee95048372
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the buildInput requiring systemd, this does not build cleanly on
macOS.
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 6d47219afb1b..cc1b9434b926 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -77,5 +77,6 @@ in buildGoPackage rec {
     license     = licenses.bsd3;
     platforms   = platforms.all;
     maintainers = with maintainers; [ thoughtpolice domenkozar rvl ];
+    broken = stdenv.targetPlatform.isDarwin;
   };
 }
