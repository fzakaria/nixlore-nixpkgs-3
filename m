From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transgui: fix crash at startup with file argument
Date: Thu, 04 Jan 2018 00:13:34 +0000
Message-ID: <33404.patch.0ee70af836aa@nixpkgs.nixlore.dev>
In-Reply-To: <33404@nixpkgs.nixlore.dev>
References: <33404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33404/commits/0ee70af836aac3f7fecdc0e26cfb9781830ee64a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/p2p/transgui/r988-compile-fix.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transgui/r988-compile-fix.patch b/pkgs/applications/networking/p2p/transgui/r988-compile-fix.patch
index fe5a04fee818..4b070d0cbe8a 100644
--- a/pkgs/applications/networking/p2p/transgui/r988-compile-fix.patch
+++ b/pkgs/applications/networking/p2p/transgui/r988-compile-fix.patch
@@ -16,7 +16,7 @@ index eb8b828..1ff2440 100644
  function ParamStrUTF8(Param: Integer): utf8string;
  begin
 -  Result:=FileUtil.ParamStrUTF8(Param);
-+  Result:=ParamStrUTF8(Param);
++  Result:=LazUtf8.ParamStrUTF8(Param);
  end;
  
  function ParamCount: integer;
