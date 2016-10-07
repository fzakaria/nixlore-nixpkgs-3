From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb: 1.0.0-beta3 -> 1.0.2
Date: Fri, 07 Oct 2016 12:17:14 +0000
Message-ID: <19326.patch.e7d4a64eaa30@nixpkgs.nixlore.dev>
In-Reply-To: <19326@nixpkgs.nixlore.dev>
References: <19326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19326/commits/e7d4a64eaa304352ab900612873bbf3b7e461834
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nosql/influxdb/deps-1.0.0-beta3.nix       | 155 -----------------
 pkgs/servers/nosql/influxdb/deps-1.0.2.nix    | 164 ++++++++++++++++++
 pkgs/servers/nosql/influxdb/v1.nix            |   4 +-
 3 files changed, 166 insertions(+), 157 deletions(-)
 delete mode 100644 pkgs/servers/nosql/influxdb/deps-1.0.0-beta3.nix
 create mode 100644 pkgs/servers/nosql/influxdb/deps-1.0.2.nix

diff --git a/pkgs/servers/nosql/influxdb/deps-1.0.0-beta3.nix b/pkgs/servers/nosql/influxdb/deps-1.0.0-beta3.nix
deleted file mode 100644
index 016e7a1624d9..000000000000
--- a/pkgs/servers/nosql/influxdb/deps-1.0.0-beta3.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-[
-{
-  goPackagePath = "collectd.org";
-  fetch = {
-    type = "git";
-    url = "https://github.com/collectd/go-collectd.git";
-    rev = "9fc824c70f713ea0f058a07b49a4c563ef2a3b98";
-    sha256 = "0kjal6bsjpnppfnlqbg7g56xwssaj2ani499yykyj817zq56hi0w";
-  };
-}
-{
-  goPackagePath = "github.com/BurntSushi/toml";
-  fetch = {
-    type = "git";
-    url = "https://github.com/BurntSushi/toml.git";
-    rev = "a4eecd407cf4129fc902ece859a0114e4cf1a7f4";
-    sha256 = "1l74zvd534k2fs73gmaq4mgl48p1i9559k1gwq4vakca727z5sgf";
-  };
-}
-{
-  goPackagePath = "github.com/bmizerany/pat";
-  fetch = {
-    type = "git";
-    url = "https://github.com/bmizerany/pat.git";
-    rev = "b8a35001b773c267eb260a691f4e5499a3531600";
-    sha256 = "11zxd45rvjm6cn3wzbi18wy9j4vr1r1hgg6gzlqnxffiizkycxmz";
-  };
-}
-{
-  goPackagePath = "github.com/boltdb/bolt";
-  fetch = {
-    type = "git";
-    url = "https://github.com/boltdb/bolt.git";
-    rev = "2f846c3551b76d7710f159be840d66c3d064abbe";
-    sha256 = "0cvpcgmzlrn87jqrflwf4pciz6i25ri1r83sq7v1z9zry1ah16r5";
-  };
-}
-{
-  goPackagePath = "github.com/davecgh/go-spew";
-  fetch = {
-    type = "git";
-    url = "https://github.com/davecgh/go-spew.git";
-    rev = "fc32781af5e85e548d3f1abaf0fa3dbe8a72495c";
-    sha256 = "1dwwd4va0qnyr256i7n8d4g24d7yyvwd0975y6v4dy06qpwir232";
-  };
-}
-{
-  goPackagePath = "github.com/dgrijalva/jwt-go";
-  fetch = {
-    type = "git";
-    url = "https://github.com/dgrijalva/jwt-go.git";
-    rev = "a2c85815a77d0f951e33ba4db5ae93629a1530af";
-    sha256 = "1m7011hdr4qa400awbdagj2m5zwfbvhinq8p5hq7ysn14xpaq5vw";
-  };
-}
-{
-  goPackagePath = "github.com/dgryski/go-bits";
-  fetch = {
-    type = "git";
-    url = "https://github.com/dgryski/go-bits.git";
-    rev = "86c69b3c986f9d40065df5bd8f765796549eef2e";
-    sha256 = "08i3p8lcisr88gmwvi8qdc8bgksxh5ydjspgfbi4aba9msybp78b";
-  };
-}
-{
-  goPackagePath = "github.com/dgryski/go-bitstream";
-  fetch = {
-    type = "git";
-    url = "https://github.com/dgryski/go-bitstream.git";
-    rev = "27cd5973303fde7d914860be1ea4b927a6be0c92";
-    sha256 = "12ji4vcfy0cz12yq43cz0w1f1k4c1kg0vwpsk1iy47kc38kzdkc6";
-  };
-}
-{
-  goPackagePath = "github.com/gogo/protobuf";
-  fetch = {
-    type = "git";
-    url = "https://github.com/gogo/protobuf.git";
-    rev = "74b6e9deaff6ba6da1389ec97351d337f0d08b06";
-    sha256 = "0045fz4bx72rikm2ggx9j1h3yrq518299qwaizrgy5jvxzj1707b";
-  };
-}
-{
-  goPackagePath = "github.com/golang/snappy";
-  fetch = {
-    type = "git";
-    url = "https://github.com/golang/snappy.git";
-    rev = "5979233c5d6225d4a8e438cdd0b411888449ddab";
-    sha256 = "0i0pvwc2a4xgsns6mr3xbc6p0sra34qsaagd7yf7v1as0z7ydl3s";
-  };
-}
-{
-  goPackagePath = "github.com/influxdata/usage-client";
-  fetch = {
-    type = "git";
-    url = "https://github.com/influxdata/usage-client.git";
-    rev = "475977e68d79883d9c8d67131c84e4241523f452";
-    sha256 = "0yhywablqqpd2x70rax1kf7yaw1jpvrc2gks8360cwisda57d3qy";
-  };
-}
-{
-  goPackagePath = "github.com/jwilder/encoding";
-  fetch = {
-    type = "git";
-    url = "https://github.com/jwilder/encoding.git";
-    rev = "b421ab402545ef5a119f4f827784c6551d9bfc37";
-    sha256 = "0sjz2cl8kpni0mh0y4269k417dj06gn2y0ppi25i3wh9p4j4i4fq";
-  };
-}
-{
-  goPackagePath = "github.com/kimor79/gollectd";
-  fetch = {
-    type = "git";
-    url = "https://github.com/kimor79/gollectd.git";
-    rev = "61d0deeb4ffcc167b2a1baa8efd72365692811bc";
-    sha256 = "0als2v4d5hlw0sqam670p3fi471ikgl3l81bp31mf3s3jssdxwfs";
-  };
-}
-{
-  goPackagePath = "github.com/paulbellamy/ratecounter";
-  fetch = {
-    type = "git";
-    url = "https://github.com/paulbellamy/ratecounter.git";
-    rev = "5a11f585a31379765c190c033b6ad39956584447";
-    sha256 = "137p62imi91zhkjcjigdd64n7f9z6djjpsxcyifgrcxs41jj9ra0";
-  };
-}
-{
-  goPackagePath = "github.com/peterh/liner";
-  fetch = {
-    type = "git";
-    url = "https://github.com/peterh/liner.git";
-    rev = "82a939e738b0ee23e84ec7a12d8e216f4d95c53f";
-    sha256 = "1187c1rqmh9k9ap5bz3p9hbjp3ad5hysykh58kgv5clah1jbkg04";
-  };
-}
-{
-  goPackagePath = "github.com/rakyll/statik";
-  fetch = {
-    type = "git";
-    url = "https://github.com/rakyll/statik.git";
-    rev = "274df120e9065bdd08eb1120e0375e3dc1ae8465";
-    sha256 = "0llk7bxmk66wdiy42h32vj1jfk8zg351xq21hwhrq7gkfljghffp";
-  };
-}
-{
-  goPackagePath = "golang.org/x/crypto";
-  fetch = {
-    type = "git";
-    url = "https://github.com/golang/crypto.git";
-    rev = "1f22c0103821b9390939b6776727195525381532";
-    sha256 = "1acy12f396sr3lrnbcnym5q72qnlign5bagving41qijzjnc219m";
-  };
-}
-]
diff --git a/pkgs/servers/nosql/influxdb/deps-1.0.2.nix b/pkgs/servers/nosql/influxdb/deps-1.0.2.nix
new file mode 100644
index 000000000000..f1c8103db331
--- /dev/null
+++ b/pkgs/servers/nosql/influxdb/deps-1.0.2.nix
@@ -0,0 +1,164 @@
+[
+  {
+    goPackagePath= "collectd.org";
+    fetch= {
+      type= "git";
+      url= "https://github.com/collectd/go-collectd.git";
+      rev= "9fc824c70f713ea0f058a07b49a4c563ef2a3b98";
+      sha256= "0kjal6bsjpnppfnlqbg7g56xwssaj2ani499yykyj817zq56hi0w";
+    };
+  }
+  {
+    goPackagePath= "github.com/BurntSushi/toml";
+    fetch= {
+      type= "git";
+      url= "https://github.com/BurntSushi/toml.git";
+      rev= "99064174e013895bbd9b025c31100bd1d9b590ca";
+      sha256= "058qrar8rvw3wb0ci1mf1axnqq2729cvv9zmdr4ms2nn9s97yiz9";
+    };
+  }
+  {
+    goPackagePath= "github.com/bmizerany/pat";
+    fetch= {
+      type= "git";
+      url= "https://github.com/bmizerany/pat.git";
+      rev= "c068ca2f0aacee5ac3681d68e4d0a003b7d1fd2c";
+      sha256= "02ayddkp2b22rixw5jldw3kb6762zzkg5zhxwcv9v9yp0x39qw6r";
+    };
+  }
+  {
+    goPackagePath= "github.com/boltdb/bolt";
+    fetch= {
+      type= "git";
+      url= "https://github.com/boltdb/bolt.git";
+      rev= "5cc10bbbc5c141029940133bb33c9e969512a698";
+      sha256= "0m3icjqymqr9hmsss61fl9lmvspq8kv0bhynkqfwpdgc9wbb1a4n";
+    };
+  }
+  {
+    goPackagePath= "github.com/davecgh/go-spew";
+    fetch= {
+      type= "git";
+      url= "https://github.com/davecgh/go-spew.git";
+      rev= "5215b55f46b2b919f50a1df0eaa5886afe4e3b3d";
+      sha256= "15h9kl73rdbzlfmsdxp13jja5gs7sknvqkpq2qizq3qv3nr1x8dk";
+    };
+  }
+  {
+    goPackagePath= "github.com/dgrijalva/jwt-go";
+    fetch= {
+      type= "git";
+      url= "https://github.com/dgrijalva/jwt-go.git";
+      rev= "9b486c879bab3fde556ce8c27d9a2bb05d5b2c60";
+      sha256= "0rpinzvbhdy27b1rs7yxwsiqp5j5yd4lw8kbyrd0f5z2q1frchk3";
+    };
+  }
+  {
+    goPackagePath= "github.com/dgryski/go-bits";
+    fetch= {
+      type= "git";
+      url= "https://github.com/dgryski/go-bits.git";
+      rev= "2ad8d707cc05b1815ce6ff2543bb5e8d8f9298ef";
+      sha256= "08mxwa4c77dgpvz2ygwd0pc929qxwff95y680mjjgbvj8yifiag2";
+    };
+  }
+  {
+    goPackagePath= "github.com/dgryski/go-bitstream";
+    fetch= {
+      type= "git";
+      url= "https://github.com/dgryski/go-bitstream.git";
+      rev= "7d46cd22db7004f0cceb6f7975824b560cf0e486";
+      sha256= "1k9l16y7l2mkfvnp2ydv9cqly8179wqd20am4zy0q77qcsawkksx";
+    };
+  }
+  {
+    goPackagePath= "github.com/gogo/protobuf";
+    fetch= {
+      type= "git";
+      url= "https://github.com/gogo/protobuf.git";
+      rev= "6abcf94fd4c97dcb423fdafd42fe9f96ca7e421b";
+      sha256= "0w5ln92b57mnc26jwm3bsa320gzgis78l2x9bhrbfs99d45079rf";
+    };
+  }
+  {
+    goPackagePath= "github.com/golang/snappy";
+    fetch= {
+      type= "git";
+      url= "https://github.com/golang/snappy.git";
+      rev= "d9eb7a3d35ec988b8585d4a0068e462c27d28380";
+      sha256= "0wynarlr1y8sm9y9l29pm9dgflxriiialpwn01066snzjxnpmbyn";
+    };
+  }
+  {
+    goPackagePath= "github.com/influxdata/usage-client";
+    fetch= {
+      type= "git";
+      url= "https://github.com/influxdata/usage-client.git";
+      rev= "475977e68d79883d9c8d67131c84e4241523f452";
+      sha256= "0yhywablqqpd2x70rax1kf7yaw1jpvrc2gks8360cwisda57d3qy";
+    };
+  }
+  {
+    goPackagePath= "github.com/jwilder/encoding";
+    fetch= {
+      type= "git";
+      url= "https://github.com/jwilder/encoding.git";
+      rev= "ac74639f65b2180a2e5eb5ff197f0c122441aed0";
+      sha256= "1zp0l4wlb8ngz8bsgzf2rhxfd0n3qj6149yjwwpwpj3mzz5rvspi";
+    };
+  }
+  {
+    goPackagePath= "github.com/kimor79/gollectd";
+    fetch= {
+      type= "git";
+      url= "https://github.com/kimor79/gollectd.git";
+      rev= "61d0deeb4ffcc167b2a1baa8efd72365692811bc";
+      sha256= "0als2v4d5hlw0sqam670p3fi471ikgl3l81bp31mf3s3jssdxwfs";
+    };
+  }
+  {
+    goPackagePath= "github.com/paulbellamy/ratecounter";
+    fetch= {
+      type= "git";
+      url= "https://github.com/paulbellamy/ratecounter.git";
+      rev= "5a11f585a31379765c190c033b6ad39956584447";
+      sha256= "137p62imi91zhkjcjigdd64n7f9z6djjpsxcyifgrcxs41jj9ra0";
+    };
+  }
+  {
+    goPackagePath= "github.com/peterh/liner";
+    fetch= {
+      type= "git";
+      url= "https://github.com/peterh/liner.git";
+      rev= "8975875355a81d612fafb9f5a6037bdcc2d9b073";
+      sha256= "17l7p6lxhlnna1w1drgh7g8afxcxxd5j472givm2g7l9v8yg4f17";
+    };
+  }
+  {
+    goPackagePath= "github.com/rakyll/statik";
+    fetch= {
+      type= "git";
+      url= "https://github.com/rakyll/statik.git";
+      rev= "274df120e9065bdd08eb1120e0375e3dc1ae8465";
+      sha256= "0llk7bxmk66wdiy42h32vj1jfk8zg351xq21hwhrq7gkfljghffp";
+    };
+  }
+  {
+    goPackagePath= "github.com/retailnext/hllpp";
+    fetch= {
+      type= "git";
+      url= "https://github.com/retailnext/hllpp.git";
+      rev= "38a7bb71b483e855d35010808143beaf05b67f9d";
+      sha256= "0zpq5yjqprzdw9ll6g9sqp8nzwkhjh4ngzhx5mxahmpajgnzz7a8";
+    };
+  }
+  {
+    goPackagePath= "golang.org/x/crypto";
+    fetch= {
+      type= "git";
+      url= "https://github.com/golang/crypto.git";
+      rev= "c197bcf24cde29d3f73c7b4ac6fd41f4384e8af6";
+      sha256= "1y2bbghi594m8p4pcm9pwrzql06179xj6zvhaghwcc6y0l48rbgp";
+    };
+  }
+]
diff --git a/pkgs/servers/nosql/influxdb/v1.nix b/pkgs/servers/nosql/influxdb/v1.nix
index f50d38180e94..57d62a596e3f 100644
--- a/pkgs/servers/nosql/influxdb/v1.nix
+++ b/pkgs/servers/nosql/influxdb/v1.nix
@@ -2,12 +2,12 @@
 
 import ./default.nix (args // rec {
   
-  version = "1.0.0-beta3";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb";
     rev = "v${version}";
-    sha256 = "1hj9wl2bfd1llc11jrv8bq18wl2y9n6fl3w6052wb530j7gsivsq";
+    sha256 = "0z8y995gm2hpxny7l5nx5fjc5c26hfgvghwmzva8d1mrlnapcsyc";
   };
 }) 
