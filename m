From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sat, 22 Aug 2020 06:56:15 +0000
Message-ID: <49413.c678605299@nixpkgs.nixlore.dev>
In-Reply-To: <49413@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#issuecomment-678605299
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I slightly modified the npm wrapper in `$out/bin` to make it possible to run commands other than `npm start`.

```diff
diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
index 87d5cb66846..0acdbe07576 100644
--- a/nixos/modules/services/video/epgstation/default.nix
+++ b/nixos/modules/services/video/epgstation/default.nix
@@ -290,7 +290,7 @@ in
         ++ optional config.services.mysql.enable "mysql.service";
 
       serviceConfig = {
-        ExecStart = "${pkgs.epgstation}/bin/epgstation";
+        ExecStart = "${pkgs.epgstation}/bin/epgstation start";
         ExecStartPre = "+${preStartScript}";
         User = username;
         Group = groupname;
diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
index ca39d68e62a..a701fa7738d 100644
--- a/pkgs/applications/video/epgstation/default.nix
+++ b/pkgs/applications/video/epgstation/default.nix
@@ -61,7 +61,6 @@ nodePackages.epgstation.override (drv: {
     ln -sfT /var/lib/epgstation/thumbnail thumbnail
 
     makeWrapper ${nodejs}/bin/npm $out/bin/epgstation \
-     --add-flags "start" \
      --run "cd $out/lib/node_modules/EPGStation" \
      --prefix PATH : ${stdenv.lib.makeBinPath runtimeDeps}
 
```
