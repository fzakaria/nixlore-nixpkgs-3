From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] egg2nix: Update to 0.2.
Date: Mon, 27 Oct 2014 11:52:54 +0000
Message-ID: <4682.patch.6ff97809c5fd@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682/commits/6ff97809c5fd27cefc3e68a6d001333bb8a3a231
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also regenerate chicken-eggs.nix - the changeset is quite big, but
subsequent changes will be smaller as egg2nix now sorts its output.
---
 .../tools/egg2nix/chicken-eggs.nix            | 513 ++++++++----------
 .../tools/egg2nix/chicken-eggs.scm            |  10 +-
 pkgs/development/tools/egg2nix/default.nix    |  16 +-
 3 files changed, 232 insertions(+), 307 deletions(-)

diff --git a/pkgs/development/tools/egg2nix/chicken-eggs.nix b/pkgs/development/tools/egg2nix/chicken-eggs.nix
index 3e7127ac3cbd..4ec9e0daa47a 100644
--- a/pkgs/development/tools/egg2nix/chicken-eggs.nix
+++ b/pkgs/development/tools/egg2nix/chicken-eggs.nix
@@ -1,361 +1,296 @@
 { pkgs, stdenv }:
 rec {
-inherit (pkgs) eggDerivation fetchegg;
+  inherit (pkgs) eggDerivation fetchegg;
 
-versions = eggDerivation {
-  name = "versions-1.15";
-
-  src = fetchegg {
-    name = "versions";
-    version = "1.15";
-    sha256 = "0qs9yq0jvz9cfd2vwvf1ya8wxxxqghhai57x0w3ywi0h4afbqivm";
-  };
-
-  buildInputs = [
-    eggdoc
-  ];
-};
+  base64 = eggDerivation {
+    name = "base64-3.3.1";
 
+    src = fetchegg {
+      name = "base64";
+      version = "3.3.1";
+      sha256 = "0wmldiwwg1jpcn07wb906nc53si5j7sa83wgyq643xzqcx4v4x1d";
+    };
 
-matchable = eggDerivation {
-  name = "matchable-3.3";
-
-  src = fetchegg {
-    name = "matchable";
-    version = "3.3";
-    sha256 = "07y3lpzgm4djiwi9y2adc796f9kwkmdr28fkfkw65syahdax8990";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
-
+  blob-utils = eggDerivation {
+    name = "blob-utils-1.0.3";
 
-http-client = eggDerivation {
-  name = "http-client-0.7.1";
+    src = fetchegg {
+      name = "blob-utils";
+      version = "1.0.3";
+      sha256 = "17vdn02fnxnjx5ixgqimln93lqvzyq4y9w02fw7xnbdcjzqm0xml";
+    };
 
-  src = fetchegg {
-    name = "http-client";
-    version = "0.7.1";
-    sha256 = "1s03zgmb7kb99ld0f2ylqgicrab9qgza53fkgsqvg7bh5njmzhxr";
+    buildInputs = [
+      setup-helper
+      string-utils
+    ];
   };
 
-  buildInputs = [
-    intarweb
-    uri-common
-    message-digest
-    md5
-    string-utils
-    sendfile
-  ];
-};
-
+  check-errors = eggDerivation {
+    name = "check-errors-1.13.0";
 
-sxml-transforms = eggDerivation {
-  name = "sxml-transforms-1.4.1";
+    src = fetchegg {
+      name = "check-errors";
+      version = "1.13.0";
+      sha256 = "12a0sn82n98jybh72zb39fdddmr5k4785xglxb16750fhy8rmjwi";
+    };
 
-  src = fetchegg {
-    name = "sxml-transforms";
-    version = "1.4.1";
-    sha256 = "1igm3h1nm1i5mwm2akk105v5k96azjm1vnl637l3l5w2yycc76a2";
+    buildInputs = [
+      setup-helper
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
+  defstruct = eggDerivation {
+    name = "defstruct-1.6";
 
+    src = fetchegg {
+      name = "defstruct";
+      version = "1.6";
+      sha256 = "0lsgl32nmb5hxqiii4r3292cx5vqh50kp6v062nfiyid9lhrj0li";
+    };
 
-eggdoc = eggDerivation {
-  name = "eggdoc-1.3.1";
-
-  src = fetchegg {
-    name = "eggdoc";
-    version = "1.3.1";
-    sha256 = "17ypr5sl2vnnzqxipybmjkm7d5wlsbp7fyq25qr6phgil8axafww";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    sxml-transforms
-  ];
-};
-
-
-sendfile = eggDerivation {
-  name = "sendfile-1.7.29";
-
-  src = fetchegg {
-    name = "sendfile";
-    version = "1.7.29";
-    sha256 = "1dc02cbkx5kixhbqjy26g6gs680vy7krc9qis1p1v4aa0b2lgj7k";
+  http-client = eggDerivation {
+    name = "http-client-0.7.1";
+
+    src = fetchegg {
+      name = "http-client";
+      version = "0.7.1";
+      sha256 = "1s03zgmb7kb99ld0f2ylqgicrab9qgza53fkgsqvg7bh5njmzhxr";
+    };
+
+    buildInputs = [
+      intarweb
+      uri-common
+      message-digest
+      md5
+      string-utils
+      sendfile
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
-
+  intarweb = eggDerivation {
+    name = "intarweb-1.3";
 
-setup-helper = eggDerivation {
-  name = "setup-helper-1.5.4";
+    src = fetchegg {
+      name = "intarweb";
+      version = "1.3";
+      sha256 = "0izlby78c25py29bdcbc0vapb6h7xgchqrzi6i51d0rb3mnwy88h";
+    };
 
-  src = fetchegg {
-    name = "setup-helper";
-    version = "1.5.4";
-    sha256 = "1k644y0md2isdcvazqfm4nyc8rh3dby6b0j3r4na4w8ryspqp6gj";
+    buildInputs = [
+      defstruct
+      uri-common
+      base64
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
-
-
-check-errors = eggDerivation {
-  name = "check-errors-1.13.0";
-
-  src = fetchegg {
-    name = "check-errors";
-    version = "1.13.0";
-    sha256 = "12a0sn82n98jybh72zb39fdddmr5k4785xglxb16750fhy8rmjwi";
+  lookup-table = eggDerivation {
+    name = "lookup-table-1.13.5";
+
+    src = fetchegg {
+      name = "lookup-table";
+      version = "1.13.5";
+      sha256 = "1nzly6rhynawlvzlyilk8z8cxz57cf9n5iv20glkhh28pz2izmrb";
+    };
+
+    buildInputs = [
+      setup-helper
+      check-errors
+      miscmacros
+      record-variants
+      synch
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-  ];
-};
+  matchable = eggDerivation {
+    name = "matchable-3.3";
 
+    src = fetchegg {
+      name = "matchable";
+      version = "3.3";
+      sha256 = "07y3lpzgm4djiwi9y2adc796f9kwkmdr28fkfkw65syahdax8990";
+    };
 
-synch = eggDerivation {
-  name = "synch-2.1.2";
-
-  src = fetchegg {
-    name = "synch";
-    version = "2.1.2";
-    sha256 = "1m9mnbq0m5jsxmd1a3rqpwpxj0l1b7vn1fknvxycc047pmlcyl00";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-    check-errors
-  ];
-};
-
+  md5 = eggDerivation {
+    name = "md5-3.1.0";
 
-record-variants = eggDerivation {
-  name = "record-variants-0.5.1";
+    src = fetchegg {
+      name = "md5";
+      version = "3.1.0";
+      sha256 = "0bka43nx8x9b0b079qpvml2fl20km19ny0qjmhwzlh6rwmzazj2a";
+    };
 
-  src = fetchegg {
-    name = "record-variants";
-    version = "0.5.1";
-    sha256 = "15wgysxkm8m4hx9nhhw9akchzipdnqc7yj3qd3zn0z7sxg4sld1h";
+    buildInputs = [
+      message-digest
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
-
-
-miscmacros = eggDerivation {
-  name = "miscmacros-2.96";
-
-  src = fetchegg {
-    name = "miscmacros";
-    version = "2.96";
-    sha256 = "1ajdgjrni10i2hmhcp4rawnxajjxry3kmq1krdmah4sf0kjrgajc";
+  message-digest = eggDerivation {
+    name = "message-digest-3.1.0";
+
+    src = fetchegg {
+      name = "message-digest";
+      version = "3.1.0";
+      sha256 = "1w6bax19dwgih78vcimiws0rja7qsd8hmbm6qqg2hf9cw3vab21s";
+    };
+
+    buildInputs = [
+      setup-helper
+      miscmacros
+      check-errors
+      variable-item
+      blob-utils
+      string-utils
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
-
+  miscmacros = eggDerivation {
+    name = "miscmacros-2.96";
 
-lookup-table = eggDerivation {
-  name = "lookup-table-1.13.5";
+    src = fetchegg {
+      name = "miscmacros";
+      version = "2.96";
+      sha256 = "1ajdgjrni10i2hmhcp4rawnxajjxry3kmq1krdmah4sf0kjrgajc";
+    };
 
-  src = fetchegg {
-    name = "lookup-table";
-    version = "1.13.5";
-    sha256 = "1nzly6rhynawlvzlyilk8z8cxz57cf9n5iv20glkhh28pz2izmrb";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-    check-errors
-    miscmacros
-    record-variants
-    synch
-  ];
-};
+  record-variants = eggDerivation {
+    name = "record-variants-0.5.1";
 
+    src = fetchegg {
+      name = "record-variants";
+      version = "0.5.1";
+      sha256 = "15wgysxkm8m4hx9nhhw9akchzipdnqc7yj3qd3zn0z7sxg4sld1h";
+    };
 
-string-utils = eggDerivation {
-  name = "string-utils-1.2.4";
-
-  src = fetchegg {
-    name = "string-utils";
-    version = "1.2.4";
-    sha256 = "07alvghg0dahilrm4jg44bndl0x69sv1zbna9l20cbdvi35i0jp1";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-    miscmacros
-    lookup-table
-    check-errors
-  ];
-};
-
+  sendfile = eggDerivation {
+    name = "sendfile-1.7.29";
 
-blob-utils = eggDerivation {
-  name = "blob-utils-1.0.3";
+    src = fetchegg {
+      name = "sendfile";
+      version = "1.7.29";
+      sha256 = "1dc02cbkx5kixhbqjy26g6gs680vy7krc9qis1p1v4aa0b2lgj7k";
+    };
 
-  src = fetchegg {
-    name = "blob-utils";
-    version = "1.0.3";
-    sha256 = "17vdn02fnxnjx5ixgqimln93lqvzyq4y9w02fw7xnbdcjzqm0xml";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-    string-utils
-  ];
-};
+  setup-helper = eggDerivation {
+    name = "setup-helper-1.5.4";
 
+    src = fetchegg {
+      name = "setup-helper";
+      version = "1.5.4";
+      sha256 = "1k644y0md2isdcvazqfm4nyc8rh3dby6b0j3r4na4w8ryspqp6gj";
+    };
 
-variable-item = eggDerivation {
-  name = "variable-item-1.3.1";
-
-  src = fetchegg {
-    name = "variable-item";
-    version = "1.3.1";
-    sha256 = "19b3mhb8kr892sz9yyzq79l0vv28dgilw9cf415kj6aq16yp4d5n";
+    buildInputs = [
+      
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-    check-errors
-  ];
-};
-
-
-message-digest = eggDerivation {
-  name = "message-digest-3.1.0";
-
-  src = fetchegg {
-    name = "message-digest";
-    version = "3.1.0";
-    sha256 = "1w6bax19dwgih78vcimiws0rja7qsd8hmbm6qqg2hf9cw3vab21s";
+  string-utils = eggDerivation {
+    name = "string-utils-1.2.4";
+
+    src = fetchegg {
+      name = "string-utils";
+      version = "1.2.4";
+      sha256 = "07alvghg0dahilrm4jg44bndl0x69sv1zbna9l20cbdvi35i0jp1";
+    };
+
+    buildInputs = [
+      setup-helper
+      miscmacros
+      lookup-table
+      check-errors
+    ];
   };
 
-  buildInputs = [
-    setup-helper
-    miscmacros
-    check-errors
-    variable-item
-    blob-utils
-    string-utils
-  ];
-};
-
+  synch = eggDerivation {
+    name = "synch-2.1.2";
 
-md5 = eggDerivation {
-  name = "md5-3.1.0";
+    src = fetchegg {
+      name = "synch";
+      version = "2.1.2";
+      sha256 = "1m9mnbq0m5jsxmd1a3rqpwpxj0l1b7vn1fknvxycc047pmlcyl00";
+    };
 
-  src = fetchegg {
-    name = "md5";
-    version = "3.1.0";
-    sha256 = "0bka43nx8x9b0b079qpvml2fl20km19ny0qjmhwzlh6rwmzazj2a";
+    buildInputs = [
+      setup-helper
+      check-errors
+    ];
   };
 
-  buildInputs = [
-    message-digest
-  ];
-};
-
+  uri-common = eggDerivation {
+    name = "uri-common-1.4";
 
-defstruct = eggDerivation {
-  name = "defstruct-1.6";
+    src = fetchegg {
+      name = "uri-common";
+      version = "1.4";
+      sha256 = "01ds1gixcn4rz657x3hr4rhw2496hsjff42ninw0k39l8i1cbh7c";
+    };
 
-  src = fetchegg {
-    name = "defstruct";
-    version = "1.6";
-    sha256 = "0lsgl32nmb5hxqiii4r3292cx5vqh50kp6v062nfiyid9lhrj0li";
+    buildInputs = [
+      uri-generic
+      defstruct
+      matchable
+    ];
   };
 
-  buildInputs = [
-    
-  ];
-};
+  uri-generic = eggDerivation {
+    name = "uri-generic-2.41";
 
+    src = fetchegg {
+      name = "uri-generic";
+      version = "2.41";
+      sha256 = "1r5jbzjllbnmhm5n0m3fcx0g6dc2c2jzp1dcndkfmxz0cl99zxac";
+    };
 
-uri-generic = eggDerivation {
-  name = "uri-generic-2.41";
-
-  src = fetchegg {
-    name = "uri-generic";
-    version = "2.41";
-    sha256 = "1r5jbzjllbnmhm5n0m3fcx0g6dc2c2jzp1dcndkfmxz0cl99zxac";
+    buildInputs = [
+      matchable
+      defstruct
+    ];
   };
 
-  buildInputs = [
-    matchable
-    defstruct
-  ];
-};
-
+  variable-item = eggDerivation {
+    name = "variable-item-1.3.1";
 
-uri-common = eggDerivation {
-  name = "uri-common-1.4";
+    src = fetchegg {
+      name = "variable-item";
+      version = "1.3.1";
+      sha256 = "19b3mhb8kr892sz9yyzq79l0vv28dgilw9cf415kj6aq16yp4d5n";
+    };
 
-  src = fetchegg {
-    name = "uri-common";
-    version = "1.4";
-    sha256 = "01ds1gixcn4rz657x3hr4rhw2496hsjff42ninw0k39l8i1cbh7c";
+    buildInputs = [
+      setup-helper
+      check-errors
+    ];
   };
-
-  buildInputs = [
-    uri-generic
-    defstruct
-    matchable
-  ];
-};
-
-
-base64 = eggDerivation {
-  name = "base64-3.3.1";
-
-  src = fetchegg {
-    name = "base64";
-    version = "3.3.1";
-    sha256 = "0wmldiwwg1jpcn07wb906nc53si5j7sa83wgyq643xzqcx4v4x1d";
-  };
-
-  buildInputs = [
-    
-  ];
-};
-
-
-intarweb = eggDerivation {
-  name = "intarweb-1.3";
-
-  src = fetchegg {
-    name = "intarweb";
-    version = "1.3";
-    sha256 = "0izlby78c25py29bdcbc0vapb6h7xgchqrzi6i51d0rb3mnwy88h";
-  };
-
-  buildInputs = [
-    defstruct
-    uri-common
-    base64
-  ];
-};
-
 }
 
-
diff --git a/pkgs/development/tools/egg2nix/chicken-eggs.scm b/pkgs/development/tools/egg2nix/chicken-eggs.scm
index 119b06703259..aae0c3f7a625 100644
--- a/pkgs/development/tools/egg2nix/chicken-eggs.scm
+++ b/pkgs/development/tools/egg2nix/chicken-eggs.scm
@@ -1,6 +1,4 @@
-(
- ;; Eggs used by egg2nix
- versions
- matchable
- http-client
- )
+;; Eggs used by egg2nix
+matchable
+http-client
+
diff --git a/pkgs/development/tools/egg2nix/default.nix b/pkgs/development/tools/egg2nix/default.nix
index f3312cf3e0f7..7b1cc682d3bf 100644
--- a/pkgs/development/tools/egg2nix/default.nix
+++ b/pkgs/development/tools/egg2nix/default.nix
@@ -5,23 +5,15 @@
 
 eggDerivation {
   src = fetchurl {
-    url = "https://github.com/the-kenny/egg2nix/archive/0.1.tar.gz";
-    sha256 = "0x1vg70rwvd4dbgp8wynlff36cnq1h9ncpag0xgn5jq0miqfr57j";
+    url = "https://github.com/the-kenny/egg2nix/archive/0.2.tar.gz";
+    sha256 = "051nsy30diapcl687pyfrvcyqh5h55fijqjhykra2nah30bmf0k0";
   };
 
-  name = "egg2nix-0.1";
+  name = "egg2nix-0.2";
   buildInputs = with chickenEggs; [
-    versions matchable http-client
+    matchable http-client
   ];
 
-  installPhase = ''
-    mkdir -p $out/bin/
-    mv egg2nix.scm $out/bin/egg2nix
-    chmod +x $out/bin/egg2nix
-
-    runHook postInstall #important - wraps the stuff in $out/bin/
-  '';
-
   meta = {
     description = "Generate nix-expression from Chicken Scheme eggs";
     homepage = https://github.com/the-kenny/egg2nix;
