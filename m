From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] styling
Date: Sat, 03 Feb 2018 15:38:04 +0000
Message-ID: <34558.patch.ebdbe707dddd@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/ebdbe707ddddbc5724e6ee78e1eae99cc23ef275
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Doxyfile                  |  4 ++--
 doxygen/customdoxygen.css | 32 ++++++++++++++++++++++++++++++--
 doxygen/header.html       | 39 +++++++++++++++++++++++++++------------
 3 files changed, 59 insertions(+), 16 deletions(-)

diff --git a/Doxyfile b/Doxyfile
index 2bb71618753b..bbe7534cb22b 100644
--- a/Doxyfile
+++ b/Doxyfile
@@ -23,5 +23,5 @@ TAB_SIZE               = 2
 HTML_HEADER            = doxygen/header.html
 HTML_FOOTER            = doxygen/footer.html
 
-HTML_EXTRA_STYLESHEET  = doxygen/customdoxygen.css
-HTML_EXTRA_FILES       = doxygen/doxy-boot.js
\ No newline at end of file
+#HTML_EXTRA_STYLESHEET  = doxygen/customdoxygen.css
+#HTML_EXTRA_FILES       = doxygen/doxy-boot.js
diff --git a/doxygen/customdoxygen.css b/doxygen/customdoxygen.css
index c20bd11bae15..e5fdea9a8e4f 100644
--- a/doxygen/customdoxygen.css
+++ b/doxygen/customdoxygen.css
@@ -11,7 +11,33 @@ margin-left: 30px !important;
 font-size: 1.15em !important;
 }
 .navbar{
- border: 0px solid #222 !important;
+ -webkit-box-shadow: 0 1px 10px rgba(0,0,0,0.1);
+ -moz-box-shadow: 0 1px 10px rgba(0,0,0,0.1);
+ box-shadow: 0 1px 10px rgba(0,0,0,0.1);
+    padding-right: 20px;
+    padding-left: 20px;
+    background-color: #fafafa;
+    background-image: -moz-linear-gradient(top,#fff,#f2f2f2);
+    background-image: -webkit-gradient(linear,0 0,0 100%,from(#fff),to(#f2f2f2));
+    background-image: -webkit-linear-gradient(top,#fff,#f2f2f2);
+    background-image: -o-linear-gradient(top,#fff,#f2f2f2);
+    background-image: linear-gradient(to bottom,#fff,#f2f2f2);
+    background-repeat: repeat-x;
+    border: 1px solid #d4d4d4;
+    -webkit-border-radius: 4px;
+    -moz-border-radius: 4px;
+    border-radius: 4px;
+    filter: progid:DXImageTransform.Microsoft.gradient(startColorstr='#ffffffff',endColorstr='#fff2f2f2',GradientType=0);
+    -webkit-box-shadow: 0 1px 4px rgba(0,0,0,0.065);
+    -moz-box-shadow: 0 1px 4px rgba(0,0,0,0.065);
+    box-shadow: 0 1px 4px rgba(0,0,0,0.065);
+}
+.logo {
+    margin-top: 10px;
+    padding-right: 5px;
+    line-height: 25px;
+    height: 25px;
+    
 }
 table{
     white-space:pre-wrap !important;
@@ -335,7 +361,9 @@ span.SRScope {
   .table-hover;
 
 }
-
+.tablist {
+    border: 1px solid;
+}
 .memItemLeft, .memTemplItemLeft {
   white-space: normal;
 }
diff --git a/doxygen/header.html b/doxygen/header.html
index 3cd1b7c0f822..7210102bfeee 100644
--- a/doxygen/header.html
+++ b/doxygen/header.html
@@ -21,22 +21,37 @@
         <link href="$relpath^$stylesheet" rel="stylesheet" type="text/css" />
         $extrastylesheet
         <link href='https://fonts.googleapis.com/css?family=Roboto+Slab' rel='stylesheet' type='text/css'>
-        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.1/css/bootstrap.min.css">
-        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.1/js/bootstrap.min.js"></script>
-        <script type="text/javascript" src="$relpath^doxy-boot.js"></script>
+        <link rel="stylesheet" href="https://nixos.org/bootstrap/css/bootstrap-responsive.min.css">
+        <link rel="stylesheet" href="https://nixos.org/bootstrap/css/bootstrap.min.css"> 
+        <link rel="stylesheet" href="https://netdna.bootstrapcdn.com/font-awesome/4.0.3/css/font-awesome.css" />
+        <!-- <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.1/js/bootstrap.min.js"></script> -->
+        <!-- <script type="text/javascript" src="$relpath^doxy-boot.js"></script> -->
         <link href="https://nixos.org/css/nixos-site.css" rel="stylesheet" type="text/css"/>
     </head>
     <body>
-        <nav class="navbar navbar-default" role="navigation">
-            <div class="container">
-                    
-                <div class="navbar-header">
-                        <img src="https://nixos.org/logo/nix-wiki.png" alt="NixOS" class="logo">Nixpkgs
+            <div class="navbar navbar-fixed-top">
+                    <div class="navbar-inner">
+                      <div class="container">
+                        <button type="button" class="btn btn-navbar" data-toggle="collapse" data-target=".nav-collapse">
+                          <span class="icon-bar"></span>
+                          <span class="icon-bar"></span>
+                          <span class="icon-bar"></span>
+                        </button>
+                        <li class="dropdown brand">
+                          <a class="dropdown-toggle" href="#" data-toggle="dropdown">
+                            <img src="https://nixos.org/logo/nix-wiki.png" alt="NixOS" class="logo" />
+                              Nixpkgs Internals
+                          </a>
+                        </li>
+                        $search
+                        <form class="navbar-search" method="get" action="https://www.google.com/search">
+                            <input name="q" type="text" class="search-query span2" placeholder="Search nixos.org"/>
+                            <input name="sitesearch" type="hidden" value="nixos.org"/>
+                          </form>
+                        </div>
+                      </div>
+                    </div>
 
-                    <!-- <a class="navbar-brand">$projectname $projectnumber</a> -->
-                </div>
-            </div>
-        </nav>
         <div id="top"><!-- do not remove this div, it is closed by doxygen! -->
             <div class="content" id="content">
                 <div class="container">
