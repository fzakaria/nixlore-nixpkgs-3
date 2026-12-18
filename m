From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sonarr: let Nix handle updates
Date: Fri, 18 Dec 2026 19:58:04 +0000
Message-ID: <604374.patch.7dd44cf1851e@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374/commits/7dd44cf1851ea5a3274037eb976979b8fd695f2e
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 pkgs/by-name/so/sonarr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 4b49584ac1fa..e1b8e6af68c0 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -105,6 +105,8 @@ buildDotnetModule {
       packageInfo = writers.writeText "package_info" ''
         PackageVersion=${version}
         PackageAuthor=[NixOS](https://nixos.org)
+        UpdateMethod=External
+        UpdateMethodMessage=Sonarr is managed by Nix. Update it through your system configuration.
       '';
     in
     lib.optionalString withFFmpeg ''
