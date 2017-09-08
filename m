From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx with nginxModules.lua is broken
Date: Fri, 08 Sep 2017 07:34:39 +0000
Message-ID: <29104.c328025127@nixpkgs.nixlore.dev>
In-Reply-To: <29104@nixpkgs.nixlore.dev>
References: <29104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29104#issuecomment-328025127
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the linked commit, I tried cargo-culting this patch and rebuilding:

```diff
diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 98141c13c0..ac7afd2115 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -73,6 +73,13 @@
       sha256 = "0wz5j4kqa6hk7ar42bkxp0hd74psjy6sfsldh1a6p93z349iz4v5";
     };
     inputs = [ pkgs.luajit ];
+
+    # needed since luajit-2.1.0-beta3
+    NIX_CFLAGS_COMPILE = [
+      "-DluaL_reg=luaL_Reg"
+      "-DluaL_getn(L,i)=((int)lua_objlen(L,i))"
+    ];
+
     preConfigure = ''
       export LUAJIT_LIB="${pkgs.luajit}/lib"
       export LUAJIT_INC="${pkgs.luajit}/include/luajit-2.0"
```
but this did not seem to make a difference.
