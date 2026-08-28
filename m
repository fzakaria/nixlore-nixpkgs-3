From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] vimPlugins.nvim-treesitter: update grammars
Date: Fri, 28 Aug 2026 20:54:42 +0000
Message-ID: <557507.patch.fd7a7543bfaa@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/fd7a7543bfaa40871a55726479f7edc6d1301d86
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205442.LlhtMsSoH6MBQZuh1xOAmvwQ56MsL0RUKiK6KAVgvEY@z>

---
 .../vim/plugins/nvim-treesitter/generated.nix | 572 ++++++++++--------
 .../vim/plugins/nvim-treesitter/overrides.nix |  13 +-
 2 files changed, 317 insertions(+), 268 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 1fb0d0910c46..5cf39a2f9f8d 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -75,12 +75,12 @@
     };
     arduino = buildGrammar {
       language = "arduino";
-      version = "0.0.0+rev=11dd46c";
+      version = "0.0.0+rev=61f0cd4";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-arduino";
-        rev = "11dd46c9ae25135c473c0003a133bb06a484af0c";
-        hash = "sha256-WTAqwfc6iuYPSyRxf1pqCASIh7H1ns6jiaMarNyWEeQ=";
+        rev = "61f0cd47a108c3509603e8845df8952e72f41264";
+        hash = "sha256-X35NbIYZt/qRz/ptJa25eL91Orpoqo+ckIgtYErWJLc=";
       };
       passthru.requires = [
         "cpp"
@@ -169,34 +169,34 @@
     };
     bibtex = buildGrammar {
       language = "bibtex";
-      version = "0.0.0+rev=8d04ed2";
+      version = "0.0.0+rev=cd1821a";
       src = fetchFromGitHub {
-        owner = "latex-lsp";
+        owner = "NvimTeX";
         repo = "tree-sitter-bibtex";
-        rev = "8d04ed27b3bc7929f14b7df9236797dab9f3fa66";
-        hash = "sha256-UOXGWm8k9YP0GUwvNEuIxeiXqJo4Jf9uBt+/oYaYUl4=";
+        rev = "cd1821a85065d19c8511a19792ba7de034747fe7";
+        hash = "sha256-nWc59mRdbu1Itmf7GePciCmyM0XQztJAVYKhQ5rFRZc=";
       };
-      meta.homepage = "https://github.com/latex-lsp/tree-sitter-bibtex";
+      meta.homepage = "https://github.com/NvimTeX/tree-sitter-bibtex";
     };
     bicep = buildGrammar {
       language = "bicep";
-      version = "0.0.0+rev=bff5988";
+      version = "0.0.0+rev=77ee75b";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-bicep";
-        rev = "bff59884307c0ab009bd5e81afd9324b46a6c0f9";
-        hash = "sha256-+qvhJgYqs8aj/Kmojr7lmjbXmskwVvbYBn4ia9wOv3k=";
+        rev = "77ee75bdaee080f3622251ca172aba223aeab8bd";
+        hash = "sha256-6DSmO5UbnR6aHVVeDom19h1R9FNQMrXN4Eqr6UNNygw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-bicep";
     };
     bitbake = buildGrammar {
       language = "bitbake";
-      version = "0.0.0+rev=9e1af18";
+      version = "0.0.0+rev=c5db6f3";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-bitbake";
-        rev = "9e1af186266318c15899a35cb4f44feb3e1215dc";
-        hash = "sha256-kfEkUFm/A9ZysAMC1dPq9FlEC52mur4sSdJdnIwTOLs=";
+        rev = "c5db6f3f34a237665ae5fe307055434cfb7c0e0d";
+        hash = "sha256-hHBrOcSIh1qVXcA9xHd2enUNysKzsNJUunlx79YwMdQ=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-bitbake";
     };
@@ -246,12 +246,12 @@
     };
     c = buildGrammar {
       language = "c";
-      version = "0.0.0+rev=f3202ac";
+      version = "0.0.0+rev=878f846";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-c";
-        rev = "f3202ac4f1041e0b0a2b908147d5dd0e951da7b1";
-        hash = "sha256-MKuStLNV7VQy1wZEBqECCRuBnzvVwmAaLTKFWG1AQkY=";
+        rev = "878f846c4643d56b4095adb1c28710c93e13b595";
+        hash = "sha256-AUiYPUlSV2CPUvTp0xcObl5IjntKddihfnpn9bFszmA=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-c";
     };
@@ -290,34 +290,34 @@
     };
     cairo = buildGrammar {
       language = "cairo";
-      version = "0.0.0+rev=6238f60";
+      version = "0.0.0+rev=44353aa";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-cairo";
-        rev = "6238f609bea233040fe927858156dee5515a0745";
-        hash = "sha256-QjCt3sRINrNbaxtNwj43+g7D3xYmuh0BIAo6wWQ/54g=";
+        rev = "44353aae5424b6d2d9e4bd453c82ab9ef884ad9e";
+        hash = "sha256-dYKj78Nkx5aL9bILdqYwyA/tp+3+ssEqPrfSjp+jkPw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-cairo";
     };
     capnp = buildGrammar {
       language = "capnp";
-      version = "0.0.0+rev=7b0883c";
+      version = "0.0.0+rev=a9236e5";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-capnp";
-        rev = "7b0883c03e5edd34ef7bcf703194204299d7099f";
-        hash = "sha256-WKrZuOMxmdGlvUI9y8JgwCNMdJ8MULucMhkmW8JCiXM=";
+        rev = "a9236e530b502cdc417a98d21fe15760647ff57a";
+        hash = "sha256-YtIMyrBnQt0RHg9bd0bIUw9kM20tbPL1CoEoPwt8oyo=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-capnp";
     };
     chatito = buildGrammar {
       language = "chatito";
-      version = "0.0.0+rev=c0ed82c";
+      version = "0.0.0+rev=39cd55e";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-chatito";
-        rev = "c0ed82c665b732395073f635c74c300f09530a7f";
-        hash = "sha256-a4M4AH6lDNX5h95i831vQzsviV8efPHn7zpZXT3CAT8=";
+        rev = "39cd55e87610010871db30e4bdad2cf312d858bd";
+        hash = "sha256-H2VfaOqgxhWtz0UehAfTlkrmgEcUkchQB2AuYOByHSc=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-chatito";
     };
@@ -345,35 +345,36 @@
     };
     cmake = buildGrammar {
       language = "cmake";
-      version = "0.0.0+rev=v0.7.6";
+      version = "0.0.0+rev=v0.7.7";
       src = fetchFromGitHub {
         owner = "uyha";
         repo = "tree-sitter-cmake";
-        tag = "v0.7.6";
-        hash = "sha256-bhxVq5Kc5aK9pQjx+zGlnBlXyJqASUrljOJjvEP3u20=";
+        tag = "v0.7.7";
+        hash = "sha256-tCkNNKsXf4LxEpuwrA9qeiHFOnIHwON1sgDBXynNMI0=";
       };
       meta.homepage = "https://github.com/uyha/tree-sitter-cmake";
     };
     comment = buildGrammar {
       language = "comment";
-      version = "0.0.0+rev=8694b20";
+      version = "0.0.0+rev=4cc62e0";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-comment";
-        rev = "8694b207ae3beffbb56b41d476396112551505f4";
-        hash = "sha256-JAIaxxfJ9stqFztWZ6yBK6LMog/wH1NDUPOrl8cPXyI=";
+        rev = "4cc62e0581a5801917c9c90159e709c980a52858";
+        hash = "sha256-8PV1OWtxCBL9/gUTrHD5kloGb9f2GIdhINkykr9JbQ8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-comment";
     };
     commonlisp = buildGrammar {
       language = "commonlisp";
-      version = "0.0.0+rev=3232350";
+      version = "0.0.0+rev=78bc749";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-commonlisp";
-        rev = "32323509b3d9fe96607d151c2da2c9009eb13a2f";
-        hash = "sha256-cNGxZXoxhnXGo4yhMHDSjF/j43JNXg1ClpqN2xJgLQU=";
+        rev = "78bc7494c66c03b2f394758231b4afdda2199ccd";
+        hash = "sha256-IkTqxkzZ+2N7gRZ7qB8KbVfoAWE0iKF3chHsdTzFyBs=";
       };
+      generate = true;
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-commonlisp";
     };
     cooklang = buildGrammar {
@@ -400,12 +401,12 @@
     };
     cpon = buildGrammar {
       language = "cpon";
-      version = "0.0.0+rev=594289e";
+      version = "0.0.0+rev=7e33868";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-cpon";
-        rev = "594289eadfec719198e560f9d7fd243c4db678d5";
-        hash = "sha256-Nr+98yrDkOS5Yh/EFmBWV9Yhv2tPfHGb4pPlLUwc+k8=";
+        rev = "7e33868517039c00a8f0bb3821838b7714e75b78";
+        hash = "sha256-SfYw3+CyLM3aOd8TYetBqVCoj9n1vTu/3MrCOuTtx9Q=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-cpon";
     };
@@ -434,14 +435,25 @@
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-css";
     };
+    cst = buildGrammar {
+      language = "cst";
+      version = "0.0.0+rev=7cf90ba";
+      src = fetchFromGitHub {
+        owner = "tree-sitter-grammars";
+        repo = "tree-sitter-cst";
+        rev = "7cf90ba553bd22f9ade01d88315798d3daf2e42c";
+        hash = "sha256-/A9C41+pnWYWkzd5Hl0RG33UfO+B0UxwKBC81kBhfMY=";
+      };
+      meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-cst";
+    };
     csv = buildGrammar {
       language = "csv";
-      version = "0.0.0+rev=f6bf6e3";
+      version = "0.0.0+rev=8a3fa76";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-csv";
-        rev = "f6bf6e35eb0b95fbadea4bb39cb9709507fcb181";
-        hash = "sha256-9mW0kT4av/ULFqLXdMuyLrMPtQxrIOKY60GQ4QDB33o=";
+        rev = "8a3fa76c436c7774b65318ab3471678637169398";
+        hash = "sha256-Mbyu+RhRLVNjFGFL1uhgYRaQlVe5dYpIHxHJaNhsUzI=";
       };
       location = "csv";
       passthru.requires = [
@@ -531,12 +543,12 @@
     };
     diff = buildGrammar {
       language = "diff";
-      version = "0.0.0+rev=ada384a";
+      version = "0.0.0+rev=3f1a49f";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-diff";
-        rev = "ada384ac7bfc1307f32de474620120add29998fb";
-        hash = "sha256-5HCBFE/99DJ9AYWSk18WRF3RGQpgpYAYA37bT54F0DI=";
+        rev = "3f1a49f4033c037654cae6c5826d0d4a447f53cc";
+        hash = "sha256-dEZSvGu8p725dVWNkqbXBKiJYbfZSOQpEchMQVHFp68=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-diff";
     };
@@ -587,23 +599,23 @@
     };
     doxygen = buildGrammar {
       language = "doxygen";
-      version = "0.0.0+rev=6069b18";
+      version = "0.0.0+rev=2673dad";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-doxygen";
-        rev = "6069b1815b139080d6c562b5ff9ae2296cbc6602";
-        hash = "sha256-nHxh54k0WXDAWkrRPEXUvf+74a0xQGL3/dYKAIM2N/8=";
+        rev = "2673dad31b78428e2f3e28fc0ce905792e9016af";
+        hash = "sha256-FoF49da6WqrjZ+8TbRpDL+uHraC0Mwk3EwN6Im/Vtaw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-doxygen";
     };
     dtd = buildGrammar {
       language = "dtd";
-      version = "0.0.0+rev=5000ae8";
+      version = "0.0.0+rev=e1c7ecc";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-xml";
-        rev = "5000ae8f22d11fbe93939b05c1e37cf21117162d";
-        hash = "sha256-QN+jQx1CrTbYpmM9mLUfjWcymGsa0Th7LVgk4thnQXU=";
+        rev = "e1c7ecca3858f3b014a5ac010eb297dea3d931f7";
+        hash = "sha256-AT91B33/E6vKPjCzm8U4B2fFp3M9SPVPnrF/VlWrfb8=";
       };
       location = "dtd";
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-xml";
@@ -742,6 +754,17 @@
       };
       meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
     };
+    expl3 = buildGrammar {
+      language = "expl3";
+      version = "0.0.0+rev=60b4297";
+      src = fetchFromGitHub {
+        owner = "NvimTeX";
+        repo = "tree-sitter-expl3";
+        rev = "60b4297ba0289dfd20945d21b579e90b491b6355";
+        hash = "sha256-MDOHwkfCBmjwPFesdfF5/d9HUS8+Nu57xdBGzptOoZ0=";
+      };
+      meta.homepage = "https://github.com/NvimTeX/tree-sitter-expl3";
+    };
     facility = buildGrammar {
       language = "facility";
       version = "0.0.0+rev=e4bfd3e";
@@ -788,12 +811,12 @@
     };
     firrtl = buildGrammar {
       language = "firrtl";
-      version = "0.0.0+rev=8503d3a";
+      version = "0.0.0+rev=ca41b40";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-firrtl";
-        rev = "8503d3a0fe0f9e427863cb0055699ff2d29ae5f5";
-        hash = "sha256-I2EMcm6bTMRODmxOOOiv+U0fhm6yoNhjCyuINfTUtlY=";
+        rev = "ca41b40915c69079c36242eaa45849201c53e89e";
+        hash = "sha256-By4LnbuqKFJ2BUiJeXpVPMOVdT0MNDWSvzDMyN7bpGw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-firrtl";
     };
@@ -866,12 +889,12 @@
     };
     func = buildGrammar {
       language = "func";
-      version = "0.0.0+rev=f780ca5";
+      version = "0.0.0+rev=ca78b0a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-func";
-        rev = "f780ca55e65e7d7360d0229331763e16c452fc98";
-        hash = "sha256-jM0VJZlfhenAZbhabpgsoRIGny3WSDoimZtwogcvaSI=";
+        rev = "ca78b0af32a4b68b0ec973b783deba3681005f40";
+        hash = "sha256-pcVqR+fOcY1xQMSMK7/wtkHkL+Z5nBTJEDxvKgQQ0XE=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-func";
     };
@@ -946,12 +969,12 @@
     };
     gitattributes = buildGrammar {
       language = "gitattributes";
-      version = "0.0.0+rev=8aa2846";
+      version = "0.0.0+rev=7f48311";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-gitattributes";
-        rev = "8aa2846322d8d4f0711156418a51edcb149ff66a";
-        hash = "sha256-MwPXkHX489/L7IhRM5i7HzH00DhiTqb+OfYA9xWqHlI=";
+        rev = "7f48311d6b1a83c1a1f5a0c16f7b36e13002ca30";
+        hash = "sha256-H9VnQms92ZQ2Ic+EmbJ1520LVkjADv5S6+JasoDBlOY=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-gitattributes";
     };
@@ -1027,12 +1050,12 @@
     };
     glsl = buildGrammar {
       language = "glsl";
-      version = "0.0.0+rev=24a6c8e";
+      version = "0.0.0+rev=efcc73b";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-glsl";
-        rev = "24a6c8ef698e4480fecf8340d771fbcb5de8fbb4";
-        hash = "sha256-TjF79WH3bX4nueYr8CbPptkNb2lNkHQNB0VZoMB35Nk=";
+        rev = "efcc73be71fbe9aca568b6d0caf78c1db5c2404b";
+        hash = "sha256-z2ULX2SqVRhi1Qx4Jtu8Bf+ui44d9a/l42RyWzzudp4=";
       };
       passthru.requires = [
         "c"
@@ -1041,12 +1064,12 @@
     };
     gn = buildGrammar {
       language = "gn";
-      version = "0.0.0+rev=bc06955";
+      version = "0.0.0+rev=e5eb1fc";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-gn";
-        rev = "bc06955bc1e3c9ff8e9b2b2a55b38b94da923c05";
-        hash = "sha256-Sn6He4YRrKJe4QvGiaauquYBVQol0lWeIuOwkdUEzkQ=";
+        rev = "e5eb1fcb6808c24cbbd5849330bc136febe00c08";
+        hash = "sha256-I/FFb2E/8wncL/0r40iebN0ssYV8xBVL1FiIlAD3OjA=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-gn";
     };
@@ -1107,12 +1130,12 @@
     };
     gosum = buildGrammar {
       language = "gosum";
-      version = "0.0.0+rev=27816eb";
+      version = "0.0.0+rev=f54d6a4";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-go-sum";
-        rev = "27816eb6b7315746ae9fcf711e4e1396dc1cf237";
-        hash = "sha256-9tPFT0ad68YVmz/R6ia1bQE5AQRBX9ZoPW4inCZIBo4=";
+        rev = "f54d6a4e7659fce9de7305832895b25b6fc3b03c";
+        hash = "sha256-UelVjL97BwSPtBwG8rwx+VcrtA1Z2sN/efN8UxJdmt8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-go-sum";
     };
@@ -1141,12 +1164,12 @@
     };
     gpg = buildGrammar {
       language = "gpg";
-      version = "0.0.0+rev=4024eb2";
+      version = "0.0.0+rev=95271ef";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-gpg-config";
-        rev = "4024eb268c59204280f8ac71ef146b8ff5e737f6";
-        hash = "sha256-aV0CUthayxs9O8Bpdoj9UyvUffLFYurOtkegJVH73Do=";
+        rev = "95271efb4dd6dbfc6d9a487da9995b4b93a06ce6";
+        hash = "sha256-94DT9pIeM/Fhy16eDR11W7w2vh7jtEsotDac1Urj0eo=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-gpg-config";
     };
@@ -1196,12 +1219,12 @@
     };
     gstlaunch = buildGrammar {
       language = "gstlaunch";
-      version = "0.0.0+rev=549aef2";
+      version = "0.0.0+rev=801457a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-gstlaunch";
-        rev = "549aef253fd38a53995cda1bf55c501174372bf7";
-        hash = "sha256-zNUx/9dxEqyqTXCxEiNnYPzplnR7l9b2L4frYpPOA9M=";
+        rev = "801457a55a776ff95b0a0ec9cb51b6727351e779";
+        hash = "sha256-vLl80b90iZVa2LrJ8rFNtp+ufcjf5eGnr5SzS97YlnU=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-gstlaunch";
     };
@@ -1219,24 +1242,25 @@
     };
     hare = buildGrammar {
       language = "hare";
-      version = "0.0.0+rev=eed7ddf";
+      version = "0.0.0+rev=7425b8c";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-hare";
-        rev = "eed7ddf6a66b596906aa8ca3d40521b8278adc6f";
-        hash = "sha256-qXLRb+5SgfBrOXta10P04ErV5z8eSM/J0Od5pk06OCc=";
+        rev = "7425b8cfc2fa6eb97be955e4e1303a46b1ea21da";
+        hash = "sha256-4ecW4Jf7JkXrSQ4rTEzyq05FBRkamC9u52vOC29waN4=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hare";
     };
     haskell = buildGrammar {
       language = "haskell";
-      version = "0.0.0+rev=98aedbd";
+      version = "0.0.0+rev=93a66d7";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-haskell";
-        rev = "98aedbd2d6947a168ba3ba3755d70b0cb6b78395";
-        hash = "sha256-eunizglx3nye3LZIAndBX/hf0BvFOWmThQwxvvjqcfU=";
+        rev = "93a66d79eb90c5e81bd4a2d71694c749bdf69c95";
+        hash = "sha256-7j5wnEhJc2juuuaJNHOMz6/nBHlW92b2SYjCptQAdiI=";
       };
+      generate = true;
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-haskell";
     };
     haskell_persistent = buildGrammar {
@@ -1252,12 +1276,12 @@
     };
     hcl = buildGrammar {
       language = "hcl";
-      version = "0.0.0+rev=64ad627";
+      version = "0.0.0+rev=ab500d3";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-hcl";
-        rev = "64ad62785d442eb4d45df3a1764962dafd5bc98b";
-        hash = "sha256-Wp+2Zqg279kfHV3Lqcn3Gx7+Nl0PH09tya/tQTh70WA=";
+        rev = "ab500d33245a48ddd76a95e75877c26711d31120";
+        hash = "sha256-MsV1A83ZlLYmTMTSu7gu3/K3qMuVBJHnagRvPLyu2PE=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hcl";
     };
@@ -1301,12 +1325,12 @@
     };
     hlsl = buildGrammar {
       language = "hlsl";
-      version = "0.0.0+rev=bab9111";
+      version = "0.0.0+rev=5df514d";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-hlsl";
-        rev = "bab9111922d53d43668fabb61869bec51bbcb915";
-        hash = "sha256-BWjgXtMN6y/0ahD44Cm8a+MxxVMpCNhkf33V/vsCBTU=";
+        rev = "5df514dff95c2af6ddafb75b7daafc524b4f4adc";
+        hash = "sha256-p0EVBiU9llAOQxvncSESMXDjz6Yep12WGTIUG/QzDsA=";
       };
       passthru.requires = [
         "cpp"
@@ -1381,12 +1405,12 @@
     };
     hyprlang = buildGrammar {
       language = "hyprlang";
-      version = "0.0.0+rev=cecd6b7";
+      version = "0.0.0+rev=e4f3040";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-hyprlang";
-        rev = "cecd6b748107d9da1f7b4ca03ef95f1f71d93b8f";
-        hash = "sha256-0zvb1XwqKuf8E5wLHOXBf/WwqNZeRhiyOh8bH+dxP4s=";
+        rev = "e4f30407068eb1d1a077822668bb3f2add888124";
+        hash = "sha256-1o6AMI9q8YRIAkvuwmR1vRTpzNTIgpKDKlut8ocWxmo=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hyprlang";
     };
@@ -1436,12 +1460,12 @@
     };
     ispc = buildGrammar {
       language = "ispc";
-      version = "0.0.0+rev=ba1bb38";
+      version = "0.0.0+rev=2beea75";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-ispc";
-        rev = "ba1bb38ac8ddfa6aa7571cbfe9b4d029f7f77447";
-        hash = "sha256-biJ30aNRzfiuDdT0Xl4h8cQ7x84ck/no272+mjydne0=";
+        rev = "2beea753511cffdab5a8a35d308029a7fc1ed7f6";
+        hash = "sha256-8KxKt67PalM9qwSoUjE0Eq1/RkHCstmvuLfFTO/+Rd0=";
       };
       passthru.requires = [
         "c"
@@ -1588,12 +1612,12 @@
     };
     julia = buildGrammar {
       language = "julia";
-      version = "0.0.0+rev=6a23d82";
+      version = "0.0.0+rev=8417f73";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-julia";
-        rev = "6a23d82eed30a608be3092a3097f0cb9ea7c8ffb";
-        hash = "sha256-TiOKId3kJqE5UrF97Xv0V5fp4tqgxGotSSam4hgCoyo=";
+        rev = "8417f730c0604d6ddf6e7fb90fb76d1c54453a37";
+        hash = "sha256-rtRGreCH6bx7P6ND3c/T8G9c+M9ZAsC7e9ta8WoY0Vw=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-julia";
@@ -1622,12 +1646,12 @@
     };
     kconfig = buildGrammar {
       language = "kconfig";
-      version = "0.0.0+rev=9ac99fe";
+      version = "0.0.0+rev=4776588";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-kconfig";
-        rev = "9ac99fe4c0c27a35dc6f757cef534c646e944881";
-        hash = "sha256-8gZZLGL7giVHQIirjUIfsx3scP1L1VTFIZX7QOyjWvk=";
+        rev = "4776588e854c235bb15403cda49b2cf09c1927d0";
+        hash = "sha256-8D/vihbhLjmWFxcIXKC9f2LngOSnspvXvXcFS/ubIR0=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-kconfig";
     };
@@ -1722,13 +1746,14 @@
     };
     lean = buildGrammar {
       language = "lean";
-      version = "0.0.0+rev=17e58e0";
+      version = "0.0.0+rev=abde1ba";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-lean";
-        rev = "17e58e074025be2404e262a3cc83964f446955a2";
-        hash = "sha256-OkSoY5s0GNNsZg89ues3D+dFIGBE7eC48QiIDSo+gqg=";
+        rev = "abde1ba2c73f701451975e009a08d3d283555632";
+        hash = "sha256-Jb1iTElP5wvXCRkxJtWe+zt+mI+ozycyv2UTWsQHxB4=";
       };
+      generate = true;
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-lean";
     };
     ledger = buildGrammar {
@@ -1755,12 +1780,12 @@
     };
     linkerscript = buildGrammar {
       language = "linkerscript";
-      version = "0.0.0+rev=f99011a";
+      version = "0.0.0+rev=827f02d";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-linkerscript";
-        rev = "f99011a3554213b654985a4b0a65b3b032ec4621";
-        hash = "sha256-Do8MIcl5DJo00V4wqIbdVC0to+2YYwfy08QWqSLMkQA=";
+        rev = "827f02d40fb2da27815d68bb6b9687aff543e6b5";
+        hash = "sha256-Av1zW5rTCTTHSGcjInWETM4q8wrX6dqyWeMs3NNGQo0=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-linkerscript";
     };
@@ -1799,45 +1824,45 @@
     };
     lua = buildGrammar {
       language = "lua";
-      version = "0.0.0+rev=10fe005";
+      version = "0.0.0+rev=2eb7203";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-lua";
-        rev = "10fe0054734eec83049514ea2e718b2a56acd0c9";
-        hash = "sha256-VzaaN5pj7jMAb/u1fyyH6XmLI+yJpsTlkwpLReTlFNY=";
+        rev = "2eb7203be0ef826d96b097b9d144a5f0ddb71b15";
+        hash = "sha256-m7geyUShRXipsm5c588gK7P2FAMYTCMGamJXRRXRBWs=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-lua";
     };
     luadoc = buildGrammar {
       language = "luadoc";
-      version = "0.0.0+rev=4d04632";
+      version = "0.0.0+rev=b84cf3d";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-luadoc";
-        rev = "4d04632a3a398b78af52e83be074883e722f40be";
-        hash = "sha256-PgRCFFOqkNH63VZXr/0Kri3rXm2zmsq8nOEUlrlE1b4=";
+        rev = "b84cf3d64fc406ae155ba421bbcaf507b1e6f059";
+        hash = "sha256-iZI6WRrHHCt0q+KmP97IDvYwcPZAlAL/1DMCoH8mJ6g=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-luadoc";
     };
     luap = buildGrammar {
       language = "luap";
-      version = "0.0.0+rev=c134aae";
+      version = "0.0.0+rev=ccdc36e";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-luap";
-        rev = "c134aaec6acf4fa95fe4aa0dc9aba3eacdbbe55a";
-        hash = "sha256-4mMUHBsdK4U4uhh8GpKlG3p/s3ZCcLX1qATPyTD4Xhg=";
+        rev = "ccdc36e82e9fc2dc483320f4111f53f7162755f6";
+        hash = "sha256-m05op4dxn3y9ekW3I36fUI8REILN6qBjfEfZ1oPNY1Q=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-luap";
     };
     luau = buildGrammar {
       language = "luau";
-      version = "0.0.0+rev=a8914d6";
+      version = "0.0.0+rev=8c7009d";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-luau";
-        rev = "a8914d6c1fc5131f8e1c13f769fa704c9f5eb02f";
-        hash = "sha256-5qbZA2mxTvrsfUrpgD+4y3oeJsifA91c/hfcVwQBRgI=";
+        rev = "8c7009de9cec5db2327ec70317104c3048027d2e";
+        hash = "sha256-TRN4Qwfq50o3uKv9Tf61pkNlOyjMpfYH5gbFRIqtqY4=";
       };
       passthru.requires = [
         "lua"
@@ -1857,23 +1882,23 @@
     };
     make = buildGrammar {
       language = "make";
-      version = "0.0.0+rev=70613f3";
+      version = "0.0.0+rev=b96175c";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-make";
-        rev = "70613f3d812cbabbd7f38d104d60a409c4008b43";
-        hash = "sha256-gyshhqVYiL0qSsMp38BM20FYc4uPgr2de5/DWsAJZGc=";
+        rev = "b96175ccd8f5419a1b781db4551b19bce7540f5a";
+        hash = "sha256-0JFAHhp9qz8w0dCNygJiPtWi8TBIZcz0w38ddi+dGr4=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-make";
     };
     markdown = buildGrammar {
       language = "markdown";
-      version = "0.0.0+rev=41ff24a";
+      version = "0.0.0+rev=a17750c";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-markdown";
-        rev = "41ff24a6c775492c543b09228aeb98d1cd2b3a0f";
-        hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
+        rev = "a17750cc77a990ed1995a148dc1fc32acc6929eb";
+        hash = "sha256-2C++8HoaGSNH0WFEPrdBG6wB1VlEC0I54Pyu4ghM608=";
       };
       location = "tree-sitter-markdown";
       passthru.requires = [
@@ -1883,12 +1908,12 @@
     };
     markdown_inline = buildGrammar {
       language = "markdown_inline";
-      version = "0.0.0+rev=41ff24a";
+      version = "0.0.0+rev=a17750c";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-markdown";
-        rev = "41ff24a6c775492c543b09228aeb98d1cd2b3a0f";
-        hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
+        rev = "a17750cc77a990ed1995a148dc1fc32acc6929eb";
+        hash = "sha256-2C++8HoaGSNH0WFEPrdBG6wB1VlEC0I54Pyu4ghM608=";
       };
       location = "tree-sitter-markdown-inline";
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
@@ -1928,23 +1953,23 @@
     };
     meson = buildGrammar {
       language = "meson";
-      version = "0.0.0+rev=3c4304d";
+      version = "0.0.0+rev=6142ade";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-meson";
-        rev = "3c4304db4aca0498c5c6e238b5e1c0050bd986da";
-        hash = "sha256-VhJw0hPmYlLOAzJPWqOHEz/c6YpFnJvhZgaMF68LiM4=";
+        rev = "6142ade1993c5ba4f4eaea28a58d08056177063c";
+        hash = "sha256-fZ6qjvW7LpS75wjJ2q+KsBS937uBd6yLpCLXXtEomjw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-meson";
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=883387b";
+      version = "0.0.0+rev=1f9d500";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "883387b78a17aa5c259753a4bcf78ad26ebe1fae";
-        hash = "sha256-d5sJ3AEdzT9mVowxvs7QgPPG6rllasJyFqik0uUrAw4=";
+        rev = "1f9d500117b15d8ef0cc80991225f89daed96c29";
+        hash = "sha256-ArSqADb32V63U/6loiDjCGJR8m0YaO62ml7/JWXBt64=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2032,12 +2057,12 @@
     };
     nqc = buildGrammar {
       language = "nqc";
-      version = "0.0.0+rev=14e6da1";
+      version = "0.0.0+rev=6b55b07";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-nqc";
-        rev = "14e6da1627aaef21d2b2aa0c37d04269766dcc1d";
-        hash = "sha256-Gf6410cWLENCgI1uIBVBl4RnRuVCHkWkn6sxusmI6j4=";
+        rev = "6b55b074588983896460faa3f7a5dcdf17812a89";
+        hash = "sha256-y+4Z6WpW1oG4SdDUciNChPuIwT9u+OcF+0sPNUKqGdk=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-nqc";
     };
@@ -2054,13 +2079,14 @@
     };
     objc = buildGrammar {
       language = "objc";
-      version = "0.0.0+rev=181a81b";
+      version = "0.0.0+rev=fbf8cb2";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-objc";
-        rev = "181a81b8f23a2d593e7ab4259981f50122909fda";
-        hash = "sha256-7W8ozhQJL+f+tQYz61EZexk9NkMu1pCAP5IIy1m3qak=";
+        rev = "fbf8cb254f5ef8c7686f9881807f08d42d262074";
+        hash = "sha256-3NsGc03VD7ctT8MkG8EeeNWtbij5y0YNR2/08J4ITXg=";
       };
+      generate = true;
       passthru.requires = [
         "c"
       ];
@@ -2118,12 +2144,12 @@
     };
     odin = buildGrammar {
       language = "odin";
-      version = "0.0.0+rev=d2ca8ef";
+      version = "0.0.0+rev=5137c09";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-odin";
-        rev = "d2ca8efb4487e156a60d5bd6db2598b872629403";
-        hash = "sha256-aPeaGERAP1Fav2QAjZy1zXciCuUTQYrsqXaSQsYG0oU=";
+        rev = "5137c097d4817df3117165d8691eef81ad7b4bcd";
+        hash = "sha256-j4NJyfgMLE5Mnb8zyF1T0x5/SoU94rjXtIVOayNNz5o=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-odin";
     };
@@ -2151,12 +2177,12 @@
     };
     pem = buildGrammar {
       language = "pem";
-      version = "0.0.0+rev=e525b17";
+      version = "0.0.0+rev=e4687f1";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-pem";
-        rev = "e525b177a229b1154fd81bc0691f943028d9e685";
-        hash = "sha256-2fhqFGLdQ5eugv405osviYUcAPMdm1N0VfGoVuI84Qk=";
+        rev = "e4687f12f35fc12d3425d673066646ec6cb86c1d";
+        hash = "sha256-h5hywM6PTs2onznP1epz7ojXu2+UqZ8cW5w9HuaUwOw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-pem";
     };
@@ -2234,12 +2260,12 @@
     };
     po = buildGrammar {
       language = "po";
-      version = "0.0.0+rev=bd860a0";
+      version = "0.0.0+rev=c817fb7";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-po";
-        rev = "bd860a0f57f697162bf28e576674be9c1500db5e";
-        hash = "sha256-/St0VxDTAF872ZlBph1TukRoO0PBIOMT0D11DZ6nSLQ=";
+        rev = "c817fb7e7705d3228cdb70991d8839f727afd2b1";
+        hash = "sha256-CYp9fCDF5PR+3qHNg5nMZj1VQD/Nmo2qH/O8PFoMSb8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-po";
     };
@@ -2257,23 +2283,23 @@
     };
     poe_filter = buildGrammar {
       language = "poe_filter";
-      version = "0.0.0+rev=205a7d5";
+      version = "0.0.0+rev=35e76c0";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-poe-filter";
-        rev = "205a7d576984feb38a9fc2d8cfe729617f9e0548";
-        hash = "sha256-oFe/U3G5Fi73YtctonfUqZe5/UScM09c98R8C3aR7yU=";
+        rev = "35e76c088bff92eafcd7e07400a50a001ffc24b8";
+        hash = "sha256-TY44hhUtRDK0g+7N+xJNH1Ahr+ROf4rf8oi7DbGAdk8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-poe-filter";
     };
     pony = buildGrammar {
       language = "pony";
-      version = "0.0.0+rev=73ff874";
+      version = "0.0.0+rev=222ee20";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-pony";
-        rev = "73ff874ae4c9e9b45462673cbc0a1e350e2522a7";
-        hash = "sha256-/9bTbep2AXLoiijeft9amMeFQ6fHXzItjH+bD/w6pDo=";
+        rev = "222ee20cd1d8dc08fc07a5309137181f26f110b6";
+        hash = "sha256-EwcfI5+fqsJR/i3pe8TayOsdRa9eMHCmQIOKLhV+N58=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-pony";
     };
@@ -2290,12 +2316,12 @@
     };
     printf = buildGrammar {
       language = "printf";
-      version = "0.0.0+rev=ec4e567";
+      version = "0.0.0+rev=0337b66";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-printf";
-        rev = "ec4e5674573d5554fccb87a887c97d4aec489da7";
-        hash = "sha256-JddrO4H7b3f/jrYag1lTAqeCzspf18SiIsVV2EJ25ZY=";
+        rev = "0337b66c02d8c931ac7cf6b186d0a0f78f99dbd8";
+        hash = "sha256-8YIFFXQ9D7t9xPbbW25aiR+QrKDRbmzln+A+uS5dgAY=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-printf";
     };
@@ -2323,12 +2349,12 @@
     };
     properties = buildGrammar {
       language = "properties";
-      version = "0.0.0+rev=6310671";
+      version = "0.0.0+rev=55f3787";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-properties";
-        rev = "6310671b24d4e04b803577b1c675d765cbd5773b";
-        hash = "sha256-LRutvpXXVK7z+xrnLQVvLY+VRg8IB/VK572PNgvsQfc=";
+        rev = "55f3787e8fe70348dad2b3a87a1ca0156fa74153";
+        hash = "sha256-mskwHlWHglyDF3VIGrEbyWGt0nRPmmoVfYlISXRBwe8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-properties";
     };
@@ -2356,12 +2382,12 @@
     };
     psv = buildGrammar {
       language = "psv";
-      version = "0.0.0+rev=f6bf6e3";
+      version = "0.0.0+rev=8a3fa76";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-csv";
-        rev = "f6bf6e35eb0b95fbadea4bb39cb9709507fcb181";
-        hash = "sha256-9mW0kT4av/ULFqLXdMuyLrMPtQxrIOKY60GQ4QDB33o=";
+        rev = "8a3fa76c436c7774b65318ab3471678637169398";
+        hash = "sha256-Mbyu+RhRLVNjFGFL1uhgYRaQlVe5dYpIHxHJaNhsUzI=";
       };
       location = "psv";
       passthru.requires = [
@@ -2382,12 +2408,12 @@
     };
     puppet = buildGrammar {
       language = "puppet";
-      version = "0.0.0+rev=15f1929";
+      version = "0.0.0+rev=cf3b095";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-puppet";
-        rev = "15f192929b7d317f5914de2b4accd37b349182a6";
-        hash = "sha256-bO5g5AdhzpB13yHklpAndUHIX7Rvd7OMjH0Ds2ATA6Q=";
+        rev = "cf3b0958b8faae1017ddf41272eace2f679853c1";
+        hash = "sha256-pHNSL6fqYm6woL6q5JLkf32Cv8iTPXZvizlDNJmxrXM=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-puppet";
     };
@@ -2404,12 +2430,12 @@
     };
     pymanifest = buildGrammar {
       language = "pymanifest";
-      version = "0.0.0+rev=debbdb8";
+      version = "0.0.0+rev=928d5a8";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-pymanifest";
-        rev = "debbdb83fe6356adc7261c41c69b45ba49c97294";
-        hash = "sha256-jaWi0F9ApUSwniN3O7x05VrCceL+0x2+98iJx9+PaZo=";
+        rev = "928d5a81de4a36f9fa35564cb560319dc0a6e349";
+        hash = "sha256-2pAPI7FoG7KZVx2TayiI3thggDUftXMDubN+WInnDfw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-pymanifest";
     };
@@ -2437,12 +2463,12 @@
     };
     qmldir = buildGrammar {
       language = "qmldir";
-      version = "0.0.0+rev=c57e008";
+      version = "0.0.0+rev=971f591";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-qmldir";
-        rev = "c57e00865a1a6f1cca83340d6dad91f13df55479";
-        hash = "sha256-FQpheeuWg66jpIVtp++2MmJmEjlE2SiNcv59vlpNtkc=";
+        rev = "971f59115a1fdffeb88885eb3d5cced516e6f6d5";
+        hash = "sha256-QORWdBe9prjQXjefpFmah7yJILX7R6oQowTG57wOpoA=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-qmldir";
     };
@@ -2459,12 +2485,12 @@
     };
     query = buildGrammar {
       language = "query";
-      version = "0.0.0+rev=8e9e223";
+      version = "0.0.0+rev=c92c0dc";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-query";
-        rev = "8e9e223812ff30854fbc912adbec696ba5f0e023";
-        hash = "sha256-TxAbPlDeNsF6j5NverXARlcGAtOcRRmjzxsZpyCoPLY=";
+        rev = "c92c0dc9a685373e0e74cd81efc38dd19dd85199";
+        hash = "sha256-FJDPXtDkjKvWt1fjSTsIoUarI8IRDvx1lwr44RbLOS8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-query";
     };
@@ -2536,23 +2562,23 @@
     };
     re2c = buildGrammar {
       language = "re2c";
-      version = "0.0.0+rev=c18a3c2";
+      version = "0.0.0+rev=5a35778";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-re2c";
-        rev = "c18a3c2f4b6665e35b7e50d6048ea3cff770c572";
-        hash = "sha256-2htX4730fNAO2NKEurDOXH1OIXFd0OfuIbH1ou3a20A=";
+        rev = "5a357788b31523ed8df002e6680d82dd9553b816";
+        hash = "sha256-7JR8RQMfxA5VTidDQN6IB5Upj5Snw1zbQCXulPa+Yks=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-re2c";
     };
     readline = buildGrammar {
       language = "readline";
-      version = "0.0.0+rev=6b744c5";
+      version = "0.0.0+rev=baea3ae";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-readline";
-        rev = "6b744c527aebd12e46a5ecb3aebdb8d621a8e83e";
-        hash = "sha256-j4rqW1H32KfEPRByHQqtL5j5GSklTDFgOQ9ST+hmv1w=";
+        rev = "baea3ae0fd0cc2b48aea59c80208e0c3b72b806c";
+        hash = "sha256-1qsAd+Fwv7khv0EapPllYF0B72LW7DfDZI+f61u6M6g=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-readline";
     };
@@ -2580,12 +2606,12 @@
     };
     requirements = buildGrammar {
       language = "requirements";
-      version = "0.0.0+rev=2c3bb29";
+      version = "0.0.0+rev=2c50b6e";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-requirements";
-        rev = "2c3bb291f497258ba417d052faa14a2dfee6d401";
-        hash = "sha256-jLG+DcdVfC2Rj8SYL3WTBWreOLJWwtxpPxzyvJl77d4=";
+        rev = "2c50b6ee389b718b20571481c368921da85bc7e3";
+        hash = "sha256-AlnJD+d5+NlPHGtxaQmZTqzNV89fA8+qYehTDkg3iHo=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-requirements";
     };
@@ -2647,23 +2673,23 @@
     };
     roc = buildGrammar {
       language = "roc";
-      version = "0.0.0+rev=dbff3e8";
+      version = "0.0.0+rev=49c5144";
       src = fetchFromGitHub {
         owner = "faldor20";
         repo = "tree-sitter-roc";
-        rev = "dbff3e8d78c7c2defd727188466fc91d4ee61ca8";
-        hash = "sha256-QKH2vCKsMoJ389sPXB6afrV+h6izqmYstRAFpzlWVR4=";
+        rev = "49c5144fee5689d1794c009e219597a154c15c54";
+        hash = "sha256-5w1VsCdpZjK2k1xOsrUP7r8cVvTHITOb9kjHxb36tx8=";
       };
       meta.homepage = "https://github.com/faldor20/tree-sitter-roc";
     };
     ron = buildGrammar {
       language = "ron";
-      version = "0.0.0+rev=7893855";
+      version = "0.0.0+rev=552e5aa";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-ron";
-        rev = "78938553b93075e638035f624973083451b29055";
-        hash = "sha256-Sp0g6AWKHNjyUmL5k3RIU+5KtfICfg3o/DH77XRRyI0=";
+        rev = "552e5aa3808fb8b05ea05e8d74bc94b40c1ffaa7";
+        hash = "sha256-Nyxszt5PrwlXJEMXXrSc14KZyZ6by5iiqDUYd9R/A0I=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-ron";
     };
@@ -2769,12 +2795,12 @@
     };
     slang = buildGrammar {
       language = "slang";
-      version = "0.0.0+rev=1dbcc4a";
+      version = "0.0.0+rev=84ebbd1";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-slang";
-        rev = "1dbcc4abc7b3cdd663eb03d93031167d6ed19f56";
-        hash = "sha256-UsZpXEJwbKn5M9dqbAv5eJgsCdNbsllbFWtNnDPvtoE=";
+        rev = "84ebbd1effededea93ecda076d261a11608090ad";
+        hash = "sha256-/R1/vhJQwngYj3W3RXxo2dQ9lkqghlopA7UoVrtU5d4=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-slang";
     };
@@ -2802,12 +2828,12 @@
     };
     smali = buildGrammar {
       language = "smali";
-      version = "0.0.0+rev=cdf4fd7";
+      version = "0.0.0+rev=3ed14a3";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-smali";
-        rev = "cdf4fd71a6e24cc1da5b1061420f2489fc9e8ff3";
-        hash = "sha256-/xHyhOxAmsRaUe1VSOsmPmEgthE3JJQe9lev+XM88S8=";
+        rev = "3ed14a35f01cb210387b21c041822dda275af0c4";
+        hash = "sha256-XcN7BK4UBjt3eNypcdSdDcAtqoHI/rtWpZTQ57ibEqk=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-smali";
     };
@@ -2914,45 +2940,45 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=df94628";
+      version = "0.0.0+rev=3330a4b";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "df94628d6880d4850573bd8e632959b118c457de";
-        hash = "sha256-249iim+1QLzamb0qZNXdn60UZrOBVd3sHMt54EyHsYA=";
+        rev = "3330a4b0ae331221b0ff9264224e8310acddc384";
+        hash = "sha256-nllvHyLcJI33nfQHRrgECASTrAktYmMnDvwJB37ALWs=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
     squirrel = buildGrammar {
       language = "squirrel";
-      version = "0.0.0+rev=072c969";
+      version = "0.0.0+rev=694541d";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-squirrel";
-        rev = "072c969749e66f000dba35a33c387650e203e96e";
-        hash = "sha256-tJBmxTD4hi9zxXMEuAX+uslo45zEawh09+tgv56s/AU=";
+        rev = "694541d9c55ccd4356094ed341fb1ad7cc0f474c";
+        hash = "sha256-GsLYvaANEb19VnmqK0TR1CE+jFVogv3xCEJ3VghuWL0=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-squirrel";
     };
     ssh_config = buildGrammar {
       language = "ssh_config";
-      version = "0.0.0+rev=0c35b24";
+      version = "0.0.0+rev=789b937";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-ssh-config";
-        rev = "0c35b243392268f48fd096607da192d76c843398";
-        hash = "sha256-hpha4bEO2/gSool/SLG2hFMKSadwcwm23TIOEiCeyFE=";
+        rev = "789b937047dcf03695f15a9aa50eaab8b3e50684";
+        hash = "sha256-QwK0uPuADqS+NxaNtuRVrFKHafmN1xC3IG0iyZA1h+Y=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-ssh-config";
     };
     starlark = buildGrammar {
       language = "starlark";
-      version = "0.0.0+rev=5654e45";
+      version = "0.0.0+rev=33d5e67";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-starlark";
-        rev = "5654e4512e83f3a3f7dfab3de80715c1e2eea4a4";
-        hash = "sha256-rCKWnd1VDezdEhnCOoKE5cduLLSOXy0oxs/n5gVy7D8=";
+        rev = "33d5e6747c8fa209e2a25e4e4b23fcc560759b8c";
+        hash = "sha256-K8MCaLFkG2gUo3PenOvvkqUBZSQmECOb+LeHq070tZ8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-starlark";
     };
@@ -3015,12 +3041,12 @@
     };
     svelte = buildGrammar {
       language = "svelte";
-      version = "0.0.0+rev=ae5199d";
+      version = "0.0.0+rev=15fc6d1";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-svelte";
-        rev = "ae5199db47757f785e43a14b332118a5474de1a2";
-        hash = "sha256-cH9h7i6MImw7KlcuVQ6XVKNjd9dFjo93J1JdTWmEpV4=";
+        rev = "15fc6d113b0ce365275981502b5b360aeb96eb9e";
+        hash = "sha256-3bmVJ+djv++i6ttWS0MvFXU7RucJSwXx167EtHr1kds=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-svelte";
     };
@@ -3037,12 +3063,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=722a65a";
+      version = "0.0.0+rev=cfa3278";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "722a65a4e1d504534a7dde2053cf6d98e746d9b3";
-        hash = "sha256-khBIJU9cSJT7A0B2THT14stzL7Rhdt3uFHD5BlBFwH4=";
+        rev = "cfa327833a465b80e38add31f0bfe5764d0dc01d";
+        hash = "sha256-2WQHw9sJeDYvWu6bcrxLEnfjL4+tX1Bayfg62gHapfo=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3094,12 +3120,12 @@
     };
     tablegen = buildGrammar {
       language = "tablegen";
-      version = "0.0.0+rev=b117088";
+      version = "0.0.0+rev=e8c5d31";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-tablegen";
-        rev = "b1170880c61355aaf38fc06f4af7d3c55abdabc4";
-        hash = "sha256-uJCn2RdTnOf/guBUhfodgQ8pMshNh+xUJZunoLwNgrM=";
+        rev = "e8c5d3179dbbe63b6d00e1d32b7e4b2ac90284b6";
+        hash = "sha256-BDK4YCTRQMQd65m6GjhQIVAu9kHHlLQlYfWrdZ3Zlxg=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-tablegen";
     };
@@ -3116,12 +3142,12 @@
     };
     tcl = buildGrammar {
       language = "tcl";
-      version = "0.0.0+rev=90e87ed";
+      version = "0.0.0+rev=f63a8c2";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-tcl";
-        rev = "90e87ed495a04fd0bf18db4be12b7033cd7402f6";
-        hash = "sha256-ZKGomeCp1skvj7ES0LWuGvcnjTwTCLcSLMoKHFhygzs=";
+        rev = "f63a8c2dcc79ace3bfaf5cf72a4d0f87773606e4";
+        hash = "sha256-iveovZ7V4RwdJxX9XjFk+LgevjAvJXk1BDVR2XTKEak=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-tcl";
     };
@@ -3161,12 +3187,12 @@
     };
     terraform = buildGrammar {
       language = "terraform";
-      version = "0.0.0+rev=64ad627";
+      version = "0.0.0+rev=ab500d3";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-hcl";
-        rev = "64ad62785d442eb4d45df3a1764962dafd5bc98b";
-        hash = "sha256-Wp+2Zqg279kfHV3Lqcn3Gx7+Nl0PH09tya/tQTh70WA=";
+        rev = "ab500d33245a48ddd76a95e75877c26711d31120";
+        hash = "sha256-MsV1A83ZlLYmTMTSu7gu3/K3qMuVBJHnagRvPLyu2PE=";
       };
       location = "dialects/terraform";
       passthru.requires = [
@@ -3174,6 +3200,17 @@
       ];
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hcl";
     };
+    test = buildGrammar {
+      language = "test";
+      version = "0.0.0+rev=81ebbc6";
+      src = fetchFromGitHub {
+        owner = "tree-sitter-grammars";
+        repo = "tree-sitter-test";
+        rev = "81ebbc669edb0f95c53fa924c7d6d75ff0b985fe";
+        hash = "sha256-QpiC/nZIp+Q2ekI0G7k7eJMj+FiY97KHiAwNTIkXPHA=";
+      };
+      meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-test";
+    };
     textproto = buildGrammar {
       language = "textproto";
       version = "0.0.0+rev=568471b";
@@ -3187,12 +3224,12 @@
     };
     thrift = buildGrammar {
       language = "thrift";
-      version = "0.0.0+rev=68fd0d8";
+      version = "0.0.0+rev=b7b9185";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-thrift";
-        rev = "68fd0d80943a828d9e6f49c58a74be1e9ca142cf";
-        hash = "sha256-owZbs8ttjKrqTA8fQ/NmBGyIUUItSUvvW4hRv0NPV8Y=";
+        rev = "b7b91859ecdb8e356f453f712ec04220691cec29";
+        hash = "sha256-CFumDo6KZfI3ez6jf/+lRC2eAzyrk+OwYySIwkHv6ow=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-thrift";
     };
@@ -3232,23 +3269,23 @@
     };
     toml = buildGrammar {
       language = "toml";
-      version = "0.0.0+rev=64b5683";
+      version = "0.0.0+rev=3aed569";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-toml";
-        rev = "64b56832c2cffe41758f28e05c756a3a98d16f41";
-        hash = "sha256-m9RlGkHiOL/PNENrdEPqtPlahSqGymsx7gZrCoN/Lsk=";
+        rev = "3aed5691e5643ab85f524a36a3f9c825d3c89a4f";
+        hash = "sha256-wWO9ViD3vh6+tsPgLLx/Xckto6E5eZQSKOr78r4pCaQ=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-toml";
     };
     tsv = buildGrammar {
       language = "tsv";
-      version = "0.0.0+rev=f6bf6e3";
+      version = "0.0.0+rev=8a3fa76";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-csv";
-        rev = "f6bf6e35eb0b95fbadea4bb39cb9709507fcb181";
-        hash = "sha256-9mW0kT4av/ULFqLXdMuyLrMPtQxrIOKY60GQ4QDB33o=";
+        rev = "8a3fa76c436c7774b65318ab3471678637169398";
+        hash = "sha256-Mbyu+RhRLVNjFGFL1uhgYRaQlVe5dYpIHxHJaNhsUzI=";
       };
       location = "tsv";
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-csv";
@@ -3337,23 +3374,23 @@
     };
     udev = buildGrammar {
       language = "udev";
-      version = "0.0.0+rev=2fcb563";
+      version = "0.0.0+rev=f09eda1";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-udev";
-        rev = "2fcb563a4d56a6b8e8c129252325fc6335e4acbf";
-        hash = "sha256-EZwYyhMOPlQoeIRCbHOIfMaO5WEK6eKIVeC1NQgm+is=";
+        rev = "f09eda10b15d55620497d788c039a5828c7fd4aa";
+        hash = "sha256-RwauK4qmYPZqBSKIExakra0SDfGAN9RGGeCnISAQ7Dc=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-udev";
     };
     ungrammar = buildGrammar {
       language = "ungrammar";
-      version = "0.0.0+rev=debd26f";
+      version = "0.0.0+rev=802eabc";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-ungrammar";
-        rev = "debd26fed283d80456ebafa33a06957b0c52e451";
-        hash = "sha256-ftvcD8I+hYqH3EGxaRZ0w8FHjBA34OSTTsrUsAOtayU=";
+        rev = "802eabc21601af9041b6e5541ccfe17d5c0124f3";
+        hash = "sha256-FctoZh/JxM93IppCsJpDXl0GgSfshjxuvVBGkucBqLI=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-ungrammar";
     };
@@ -3381,12 +3418,12 @@
     };
     uxntal = buildGrammar {
       language = "uxntal";
-      version = "0.0.0+rev=ad9b638";
+      version = "0.0.0+rev=d0d8bb4";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-uxntal";
-        rev = "ad9b638b914095320de85d59c49ab271603af048";
-        hash = "sha256-hR0EaYv1++MJ0pdBl3ZtyEljitnp5hgFWQa9F6b1KE4=";
+        rev = "d0d8bb4bbf07129cfab608919b0d4bc601b54532";
+        hash = "sha256-7S5iGApD0xmaQ014aZG/K96g2dquQlteVRFyKXVqJZA=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-uxntal";
     };
@@ -3449,12 +3486,12 @@
     };
     vim = buildGrammar {
       language = "vim";
-      version = "0.0.0+rev=70521bc";
+      version = "0.0.0+rev=ba41904";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-vim";
-        rev = "70521bc96d5f09e7ac80effe0d563f45b68cdcfc";
-        hash = "sha256-E01x22Vkbn5jeo7+PohPD4JOOCGhZQYQOZqlQou7nns=";
+        rev = "ba41904fb44cf53e4ca8bc0ea93715c55ad02b74";
+        hash = "sha256-l+oC4Y/TOM7BQGw511Za6SDSmLask6nwasx8HvsOln8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-vim";
     };
@@ -3482,12 +3519,12 @@
     };
     vue = buildGrammar {
       language = "vue";
-      version = "0.0.0+rev=ce8011a";
+      version = "0.0.0+rev=8b28a02";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-vue";
-        rev = "ce8011a414fdf8091f4e4071752efc376f4afb08";
-        hash = "sha256-pCoyDRuRCpfpJh7vQIM8yZz5aPcqrdYlTJGM/K5oQFs=";
+        rev = "8b28a02df3165b67723067d744b0c8987a6335ea";
+        hash = "sha256-G2rK+5j++eu1QDxPDzBvEMbvlLW1/Bxxr+IZh+UzAfE=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-vue";
     };
@@ -3505,12 +3542,12 @@
     };
     wgsl_bevy = buildGrammar {
       language = "wgsl_bevy";
-      version = "0.0.0+rev=d9306a7";
+      version = "0.0.0+rev=8bd1075";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-wgsl-bevy";
-        rev = "d9306a798ede627001a8e5752f775858c8edd7e4";
-        hash = "sha256-G92wC2BJXGl+eogbuiaSOLKss+5QTm9RFFRSc2Rgqzw=";
+        rev = "8bd107581a1df765ba609504a8f5def81cc6d7b3";
+        hash = "sha256-UhJz+Wlm2Q0q03dtljPRHK7u+OOkzaPRM3diCj8lqyw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-wgsl-bevy";
     };
@@ -3549,23 +3586,23 @@
     };
     xcompose = buildGrammar {
       language = "xcompose";
-      version = "0.0.0+rev=a51d636";
+      version = "0.0.0+rev=36f3c4f";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-xcompose";
-        rev = "a51d6366f041dbefec4da39a7eb3168a9b1cbc0e";
-        hash = "sha256-3V+elXkVBk2aZnDy5Q/MDpBWEWb/mvjh2t2pnjnzgA0=";
+        rev = "36f3c4fa6a1b45afa1b1fa351eadfb7127b8cccb";
+        hash = "sha256-vy+sjhzUQpKdu20Fu2pbBQYyD15M1Yx9OjBL09gJHy4=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-xcompose";
     };
     xml = buildGrammar {
       language = "xml";
-      version = "0.0.0+rev=5000ae8";
+      version = "0.0.0+rev=e1c7ecc";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-xml";
-        rev = "5000ae8f22d11fbe93939b05c1e37cf21117162d";
-        hash = "sha256-QN+jQx1CrTbYpmM9mLUfjWcymGsa0Th7LVgk4thnQXU=";
+        rev = "e1c7ecca3858f3b014a5ac010eb297dea3d931f7";
+        hash = "sha256-AT91B33/E6vKPjCzm8U4B2fFp3M9SPVPnrF/VlWrfb8=";
       };
       location = "xml";
       passthru.requires = [
@@ -3586,12 +3623,12 @@
     };
     yaml = buildGrammar {
       language = "yaml";
-      version = "0.0.0+rev=a1c4812";
+      version = "0.0.0+rev=5388350";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-yaml";
-        rev = "a1c4812a73ec5e089de8e441fdea3a921e8d5079";
-        hash = "sha256-I4jI68HNDyV6cqa6S9cLqoKwnw/E2pFHbOimhHJISMY=";
+        rev = "53883504a69172b4d9e94684ebeacf0b53dc1d83";
+        hash = "sha256-4/ZuAhn4YOHCGWfT3q8WIv4pAFUzoJqi1sErCkIPa40=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-yaml";
     };
@@ -3609,23 +3646,23 @@
     };
     yuck = buildGrammar {
       language = "yuck";
-      version = "0.0.0+rev=6c60112";
+      version = "0.0.0+rev=ef16b25";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-yuck";
-        rev = "6c60112b3b3e739fb1ca4a8ea4bea2b6ffe11318";
-        hash = "sha256-ZbUN9lv2nGgpQ0rU+H38gSCdCSav//47ESHXDMuQX7c=";
+        rev = "ef16b258ed48d6d8d630568417726bd4d1cd3c28";
+        hash = "sha256-lge9zaX99xVK/1HqXTTHKq3Oo8pbWEiMYgVr/y308dY=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-yuck";
     };
     zig = buildGrammar {
       language = "zig";
-      version = "0.0.0+rev=6479aa1";
+      version = "0.0.0+rev=6cf5c45";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-zig";
-        rev = "6479aa13f32f701c383083d8b28360ebd682fb7d";
-        hash = "sha256-T9Q6EhJ20tH5v1fUlnNA3UcdX52DMZE/PQjPWQtcHw0=";
+        rev = "6cf5c45cdfeaf7cb2691fb35927b4794380ae1f6";
+        hash = "sha256-NBHByY7v3ESDbaoeHI9w5yDW3w9ga63MulDlLs87zH8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-zig";
     };
@@ -3789,6 +3826,9 @@
     css = buildQueries {
       language = "css";
     };
+    cst = buildQueries {
+      language = "cst";
+    };
     csv = buildQueries {
       language = "csv";
       requires = [
@@ -3879,6 +3919,9 @@
     erlang = buildQueries {
       language = "erlang";
     };
+    expl3 = buildQueries {
+      language = "expl3";
+    };
     facility = buildQueries {
       language = "facility";
     };
@@ -4588,6 +4631,9 @@
         "hcl"
       ];
     };
+    test = buildQueries {
+      language = "test";
+    };
     textproto = buildQueries {
       language = "textproto";
     };
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index ca6b60a1b9b1..6c8ff2191c8d 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -54,11 +54,14 @@ let
 
   inherit (generated) queries;
 
-  parsers = generated.parsers // {
-    hjson = generated.parsers.hjson.overrideAttrs {
-      preBuild = "tree-sitter generate src/grammar.json";
-    };
-  };
+  parsers =
+    generated.parsers
+    // lib.genAttrs [ "commonlisp" "hjson" "objc" ] (
+      lang:
+      generated.parsers.${lang}.overrideAttrs {
+        preBuild = "tree-sitter generate src/grammar.json";
+      }
+    );
 
   queriesWithDeps = lib.mapAttrs (
     lang: query:
