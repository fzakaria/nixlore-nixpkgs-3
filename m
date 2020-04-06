From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Mon, 06 Apr 2020 00:20:08 +0000
Message-ID: <84189.c609509968@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-609509968
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I had to make a minor change to follow "recent" standards (namely deprecation of types.loaOf):
```diff
-    users.users = lib.optionalAttrs (cfg.user == name) (lib.singleton {                                               
-      inherit name;
-      inherit uid;
-      group = cfg.group;
-      description = "Peertube user";
-      home = cfg.dataDir;
-      useDefaultShell = true;
-    });                                                                                                               
-    users.groups = lib.optionalAttrs (cfg.group == name) (lib.singleton {                                             
-      inherit name;
-      inherit gid;
-    });
+    users.users = lib.optionalAttrs (cfg.user == name) {                                                              
+      "${name}" = {                                                                                                   
+        inherit uid;
+        group = cfg.group;                                                                                            
+        description = "Peertube user";
+        home = cfg.dataDir;                                                                                           
+        useDefaultShell = true;
+      };
+    };
+    users.groups = lib.optionalAttrs (cfg.group == name) {
+      "${name}" = {                                                                                                   
+        inherit gid;
+      };
+    };
```

Apart from that, this PR should provide a working peertube instance :smile:
