From: "Burke Libbey" <burke@libbey.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Finish optimistic update of macOS packages
Date: Mon, 29 Apr 2019 21:47:10 +0000
Message-ID: <60439.patch.6513e83ccbb8@nixpkgs.nixlore.dev>
In-Reply-To: <60439@nixpkgs.nixlore.dev>
References: <60439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60439/commits/6513e83ccbb8c729ff064ef6f88fb7643bd5706a
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/default.nix  | 233 ++++++++----------
 1 file changed, 108 insertions(+), 125 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index ebd769b32aa3..bb85e8d7a30f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -67,51 +67,31 @@ let
       top                                  = "111.220.1";    # 07yc3gkazzbdmag0297qm1favsvzb8kwwnk9pr467a1xjpchbl1m
       xnu                                  = "4903.221.2";   # 1szlwx53mk7w2ic7qzvi3cz25zcrhiwq6j7g2yr34i7xmimzd967
     };
+    # Released July 2017
+    "macos-10.12.6" = {
+      # Latest releases as of 2019-04-29, not listed in 10.13 - 10.14.1
+      security_dotmac_tp = "55107.1";
+    }
     # Released July 2016
     "osx-10.11.6" = {
       # Latest release as of 2019-04-29, not listed in 10.12 - 10.14.1
       SmartCardServices = "55111";
     };
-    # Released August 2015
-    "osx-10.10.5" = {
-      ICU           = "531.48";
-      security_systemkeychain = "55202";
-
-      IOAudioFamily                        = "203.3";
-      IOFireWireFamily                     = "458";
-      IOFWDVComponents                     = "207.4.1";
-      IOFireWireAVC                        = "423";
-      IOFireWireSBP2                       = "427";
-      IOFireWireSerialBusProtocolTransport = "251.0.1";
-      IOGraphics                           = "485.40.1";
-      IOHIDFamily                          = "606.40.1";
-      IONetworkingFamily                   = "101";
-      IOSerialFamily                       = "74.20.1";
-      IOStorageFamily                      = "182.1.1";
-      IOBDStorageFamily                    = "14";
-      IOCDStorageFamily                    = "51";
-      IODVDStorageFamily                   = "35";
-      IOKitUser                            = "1050.20.2";
-    };
     # Released September 2014
     "osx-10.9.5" = {
-      launchd            = "842.92.1";
-      libauto            = "185.5";
-      Libc               = "997.90.3"; # We use this, but not from here
-      Libsystem          = "1197.1.1";
-      Security           = "55471.14.18";
-      security_dotmac_tp = "55107.1";
-
-      IOStorageFamily = "172";
+      # Latest releases as of 2019-04-29, not listed in 10.10 - 10.14.1
+      launchd = "842.92.1";
     };
     # Released September 2013
     "osx-10.8.5" = {
-      configd     = "453.19";
-      Libc        = "825.40.1";
+      # Used as Libc_old
+      Libc = "825.40.1";
+      # Latest releases as of 2019-04-29, not listed in 10.9 - 10.14.1
       IOUSBFamily = "630.4.5";
     };
     # Released June 2013
     "osx-10.8.4" = {
+      # Used as IOUSBFamily_older. I'm not totally clear on why.
       IOUSBFamily = "560.4.2";
     };
     # Released September 2012
@@ -158,8 +138,8 @@ let
 
     # Released October 2018, latest as of 2019-04-29, corresponds to macOS 10.14.1.
     "dev-tools-10.1" = {
-      developer_cmds = "66";
-      bootstrap_cmds = "96.20.2.200.4";
+      developer_cmds = "66";            # 0q08m4cxxwph7gxqravmx13l418p1i050bd46zwksn9j9zpw9mlr
+      bootstrap_cmds = "96.20.2.200.4"; # 18arr8dkph9aa1pp0k90akm3f1f1qn7n7wcxm44na2x91l6lkcfb
     }
     # Released October 2011, corresponds to OSX 10.7.2
     "dev-tools-4.2" = {
@@ -203,116 +183,119 @@ let
   };
 
   IOKitSpecs = {
-    IOAudioFamily                        = fetchApple "osx-10.10.5" "0ggq7za3iq8g02j16rj67prqhrw828jsw3ah3bxq8a1cvr55aqnq";
-    IOFireWireFamily                     = fetchApple "osx-10.10.5" "059qa1m668kwvchl90cqcx35b31zaqdg61zi11y1imn5s389y2g1";
-    IOFWDVComponents                     = fetchApple "osx-10.10.5" "1brr0yn6mxgapw3bvlhyissfksifzj2mqsvj9vmps6zwcsxjfw7m";
-    IOFireWireAVC                        = fetchApple "osx-10.10.5" "194an37gbqs9s5s891lmw6prvd1m2362602s8lj5m89fp9h8mbal";
-    IOFireWireSBP2                       = fetchApple "osx-10.10.5" "1mym158kp46y1vfiq625b15ihh4jjbpimfm7d56wlw6l2syajqvi";
-    IOFireWireSerialBusProtocolTransport = fetchApple "osx-10.10.5" "09kiq907qpk94zbij1mrcfcnyyc5ncvlxavxjrj4v5braxm78lhi";
-    IOGraphics                           = fetchApple "osx-10.10.5" "1z0x3yrv0p8pfdqnvwf8rvrf9wip593lhm9q6yzbclz3fn53ad0p";
-    IOHIDFamily                          = fetchApple "osx-10.10.5" "0yibagwk74imp3j3skjycm703s5ybdqw0qlsmnml6zwjpbrz5894";
-    IONetworkingFamily                   = fetchApple "osx-10.10.5" "04as1hc8avncijf61mp9dmplz8vb1inhirkd1g74gah08lgrfs9j";
-    IOSerialFamily                       = fetchApple "osx-10.10.5" "0jh12aanxcigqi9w6wqzbwjdin9m48zwrhdj3n4ki0h41sg89y91";
-    IOStorageFamily                      = fetchApple "osx-10.9.5"  "0w5yr8ppl82anwph2zba0ppjji6ipf5x410zhcm1drzwn4bbkxrj";
-    IOBDStorageFamily                    = fetchApple "osx-10.10.5" "1rbvmh311n853j5qb6hfda94vym9wkws5w736w2r7dwbrjyppc1q";
-    IOCDStorageFamily                    = fetchApple "osx-10.10.5" "1905sxwmpxdcnm6yggklc5zimx1558ygm3ycj6b34f9h48xfxzgy";
-    IODVDStorageFamily                   = fetchApple "osx-10.10.5" "1fv82rn199mi998l41c0qpnlp3irhqp2rb7v53pxbx7cra4zx3i6";
-    # There should be an IOStreamFamily project here, but they haven't released it :(
-    IOUSBFamily                          = fetchApple "osx-10.8.5"  "1znqb6frxgab9mkyv7csa08c26p9p0ip6hqb4wm9c7j85kf71f4j"; # This is from 10.8 :(
-    IOUSBFamily_older                    = fetchApple "osx-10.8.4"  "113lmpz8n6sibd27p42h8bl7a6c3myc6zngwri7gnvf8qlajzyml" "IOUSBFamily"; # This is even older :(
-    IOKitUser                            = fetchApple "osx-10.10.5" "1jzndziv97bhjxmla8nib5fpcswbvsxr04447g251ls81rw313lb";
-    # There should be an IOVideo here, but they haven't released it :(
+    IOAudioFamily                        = fetchApple "macos-10.14.1" "1lx0577vxwxmr60ilq8sblmc42jk60r5wdqkpl9iw68j63qa2ks4";
+    IOFireWireFamily                     = fetchApple "macos-10.14.1" "0jqhqj98h1q5v78nsy3f4rvnxb6vjk4r2w2xpmx2xyzkadvvp445";
+    IOFWDVComponents                     = fetchApple "macos-10.14.1" "0jy5gh8v8x5pflwrc2zhbq2crfny9jx5r6y86iqk2jnjsbq40wzp";
+    IOFireWireAVC                        = fetchApple "macos-10.14.1" "05iky2rdnfrvpgn9d78pmlf0fbxmaw3lkvpybv98hp8lg5948a18";
+    IOFireWireSBP2                       = fetchApple "macos-10.14.1" "0iqmbh1rl4jl5j1pngynf1w37lnwlshwdrg6xvwfysccvdh7626x";
+    IOFireWireSerialBusProtocolTransport = fetchApple "macos-10.14.1" "040draw04kiw9w2vxmsvk4ax4w30fwrl0n9wa4jpb0rap8m6jsjs";
+    IOGraphics                           = fetchApple "macos-10.14.1" "1x2q2isx7v08d1m1ma496g9290qyl924axxh18jk80hzmxmdf05p";
+    IOHIDFamily                          = fetchApple "macos-10.14.1" "1ns8s5kilh11cavn17qg3kvnwa0lz69nhp8l4pza8iw8xppajvn4";
+    IONetworkingFamily                   = fetchApple "macos-10.14.1" "10hh6gpqsj4wkdh006b13h3vn4imxn1q6bir1wwkyi57v8aalhhm";
+    IOSerialFamily                       = fetchApple "macos-10.14.1" "0af2avsvy9sbp7czwbbw49sxxbggk5fbir2r9wmll62iqzh0wama";
+    IOStorageFamily                      = fetchApple "macos-10.14.1" "1zv2ca9nkshpk32iw8avkzjfhaz9y91aapjh7qwhp7z6y6lav0rf";
+    IOBDStorageFamily                    = fetchApple "macos-10.14.1" "0kd00rd37jcnx3j9q9qsx1b56hy6i1hnbjglgp1vqhg7cwq73s19";
+    IOCDStorageFamily                    = fetchApple "macos-10.14.1" "1ws0yr9ycvhav78qc0gqchisv3598n4mb9k2898cqgy2ncbivxyz";
+    IODVDStorageFamily                   = fetchApple "macos-10.14.1" "1xrj8v6bjcagnana58sq8amj1l87h5f9w5pi397wncyg7kbc8xwi";
+    IOKitUser                            = fetchApple "macos-10.14.1" "1gjksrmg5iw7krpl4i1gk2fbfpq87z531yvf34rh52gakx41x1s5";
+
+    # IOUSBFamily hasn't been released in a long while, so we provide two older versions.
+    IOUSBFamily       = fetchApple "osx-10.8.5" "1znqb6frxgab9mkyv7csa08c26p9p0ip6hqb4wm9c7j85kf71f4j";
+    IOUSBFamily_older = fetchApple "osx-10.8.4" "113lmpz8n6sibd27p42h8bl7a6c3myc6zngwri7gnvf8qlajzyml" "IOUSBFamily";
+
+    # IOStreamFamily has not been released.
+    # IOVideo has not been released.
   };
 
   IOKitSrcs = stdenv.lib.mapAttrs (name: value: if stdenv.lib.isFunction value then value name else value) IOKitSpecs;
 
+  # It's not entirely clear to me why we're using an ancient version here.
   adv_cmds = applePackage "adv_cmds" "osx-10.5.8" "102ssayxbg9wb35mdmhswbnw0bg7js3pfd8fcbic83c5q3bqa6c6" {};
 
   packages = {
     SmartCardServices = applePackage "SmartCardServices" "osx-10.11.6" "1qqjlbi6j37mw9p3qpfnwf14xh9ff8h5786bmvzwc4kblfglabkm" {};
 
     inherit (adv_cmds) ps locale;
-    architecture    = applePackage "architecture"      "macos-10.14.1"     "TODO" {};
-    bootstrap_cmds  = applePackage "bootstrap_cmds"    "dev-tools-10.1"   "1v5dv2q3af1xwj5kz0a5g54fd5dm6j4c9dd2g66n4kc44ixyrhp3" {};
-    bsdmake         = applePackage "bsdmake"           "dev-tools-3.2.6" "11a9kkhz5bfgi1i8kpdkis78lhc6b5vxmhd598fcdgra1jw4iac2" {};
-    CarbonHeaders   = applePackage "CarbonHeaders"     "osx-10.6.8"      "1zam29847cxr6y9rnl76zqmkbac53nx0szmqm9w5p469a6wzjqar" {};
-    CommonCrypto    = applePackage "CommonCrypto"      "macos-10.14.1"     "TODO" {};
-    configd         = applePackage "configd"           "osx-10.8.5"      "1gxakahk8gallf16xmhxhprdxkh3prrmzxnmxfvj0slr0939mmr2" {};
-    copyfile        = applePackage "copyfile"          "macos-10.14.1"     "TODO" {};
-    Csu             = applePackage "Csu"               "macos-10.14.1"     "TODO" {};
-    dtrace          = applePackage "dtrace"            "macos-10.14.1"     "TODO" {};
-    dtrace-xcode    = applePackage "dtrace/xcode.nix"  "macos-10.14.1"     "TODO" {};
-    dyld            = applePackage "dyld"              "macos-10.14.1"     "TODO" {};
-    eap8021x        = applePackage "eap8021x"          "macos-10.14.1"     "TODO" {};
-
-    # Splicing is currently broken in Nixpkgs
-    # cctools need to be specified manually here to handle this
-    ICU             = applePackage "ICU"               "osx-10.10.5"     "1qihlp42n5g4dl0sn0f9pc0bkxy1452dxzf0vr6y5gqpshlzy03p" {};
+    architecture   = applePackage "architecture"     "macos-10.14.1"   "0qglcmhnn96ibfhzk9l6yjminnvzcswrhfvhqjzw7b1vcmwgh3p4" {};
+    bootstrap_cmds = applePackage "bootstrap_cmds"   "dev-tools-10.1"  "1v5dv2q3af1xwj5kz0a5g54fd5dm6j4c9dd2g66n4kc44ixyrhp3" {};
+    bsdmake        = applePackage "bsdmake"          "dev-tools-3.2.6" "11a9kkhz5bfgi1i8kpdkis78lhc6b5vxmhd598fcdgra1jw4iac2" {};
+    CarbonHeaders  = applePackage "CarbonHeaders"    "osx-10.6.8"      "1zam29847cxr6y9rnl76zqmkbac53nx0szmqm9w5p469a6wzjqar" {};
+    CommonCrypto   = applePackage "CommonCrypto"     "macos-10.14.1"   "1hsv6pwx99b2bzacwrbkdm33rx4d5sga9aai1jhnl0dy9fd4hrvq" {};
+    configd        = applePackage "configd"          "macos-10.14.1"   "04mcj4vvfmqpwp756nb0lpmq5n963cw2xbx00wxabg4lhcn7v2sh" {};
+    copyfile       = applePackage "copyfile"         "macos-10.14.1"   "0msmb8lqicn835x4rqa05gdhycsx1m0lmb34ghph0qhc4sh9a6qm" {};
+    Csu            = applePackage "Csu"              "macos-10.14.1"   "0yh5mslyx28xzpv8qww14infkylvc1ssi57imhi471fs91sisagj" {};
+    dtrace         = applePackage "dtrace"           "macos-10.14.1"   "01qfg70w2s1qmywbrra7h2m2y6fig61x93a81jkpdsp9fjcc100r" {};
+    dtrace-xcode   = applePackage "dtrace/xcode.nix" "macos-10.14.1"   "01qfg70w2s1qmywbrra7h2m2y6fig61x93a81jkpdsp9fjcc100r" {};
+    dyld           = applePackage "dyld"             "macos-10.14.1"   "0dyx4xyl7rzavvizaym3jwxrfkwljkg6f6l8pjvp1d8cpxbg54g8" {};
+    eap8021x       = applePackage "eap8021x"         "macos-10.14.1"   "14hqawac3cvmgw6y3bgf4lhqvslf3fyi5fzvws70r77726v5z6p8" {};
+    ICU            = applePackage "ICU"              "osx-10.10.5"     "1qihlp42n5g4dl0sn0f9pc0bkxy1452dxzf0vr6y5gqpshlzy03p" {};
 
-    IOKit           = applePackage "IOKit"             "macos-10.14.1"     "TODO" { inherit IOKitSrcs; };
-    launchd         = applePackage "launchd"           "osx-10.9.5"      "0w30hvwqq8j5n90s3qyp0fccxflvrmmjnicjri4i1vd2g196jdgj" {};
-    libauto         = applePackage "libauto"           "osx-10.9.5"      "17z27yq5d7zfkwr49r7f0vn9pxvj95884sd2k6lq6rfaz9gxqhy3" {};
+    # TODO(burke): sum will need update
+    IOKit   = applePackage "IOKit"   "macos-10.14.1" "0kcbrlyxcyirvg5p95hjd9k8a01k161zg0bsfgfhkb90kh2s8x00" { inherit IOKitSrcs; };
+    launchd = applePackage "launchd" "osx-10.9.5"    "0w30hvwqq8j5n90s3qyp0fccxflvrmmjnicjri4i1vd2g196jdgj" {};
+    libauto = applePackage "libauto" "macos-10.14.1" "1v0drlaflgsm9k7l2lpv2ksy3l7c7i25z7hirqmc1mywzp776r0f" {};
+    # TODO(burke): What.
     Libc            = applePackage "Libc"              "osx-10.11.5"     "1qv7r0dgz06jy9i5agbqzxgdibb0m8ylki6g5n5pary88lzrawfd" {
       Libc_10-9 = fetchzip {
         url    = "http://www.opensource.apple.com/tarballs/Libc/Libc-997.90.3.tar.gz";
         sha256 = "1xchgxkxg5288r2b9yfrqji2gsgdap92k4wx2dbjwslixws12pq7";
       };
     };
-    Libc_old        = applePackage "Libc/825_40_1.nix" "osx-10.8.5"      "0xsx1im52gwlmcrv4lnhhhn9dyk5ci6g27k6yvibn9vj8fzjxwcf" {};
-    libclosure      = applePackage "libclosure"        "macos-10.14.1"     "TODO" {};
-    libdispatch     = applePackage "libdispatch"       "osx-10.10.5"     "0jsfbzp87lwk9snlby0hd4zvj7j894p5q3cw0wdx9ny1mcp3kdcj" {};
-    libiconv        = applePackage "libiconv"          "macos-10.14.1"     "TODO" {};
-    Libinfo         = applePackage "Libinfo"           "macos-10.14.1"     "TODO" {};
-    Libm            = applePackage "Libm"              "osx-10.7.4"      "02sd82ig2jvvyyfschmb4gpz6psnizri8sh6i982v341x6y4ysl7" {};
-    Libnotify       = applePackage "Libnotify"         "macos-10.14.1"     "TODO" {};
-    libplatform     = applePackage "libplatform"       "macos-10.14.1"     "TODO" {};
-    libpthread      = applePackage "libpthread"        "macos-10.14.1"     "TODO" {};
-    libresolv       = applePackage "libresolv"         "macos-10.14.1"     "TODO" {};
-    Libsystem       = applePackage "Libsystem"         "macos-10.14.1"     "TODO" {};
-    libutil         = applePackage "libutil"           "macos-10.14.1"     "TODO" {};
-    libutil-new     = applePackage "libutil/new.nix"   "macos-10.14.1"     "TODO" {};
-    libunwind       = applePackage "libunwind"         "macos-10.14.1"     "TODO" {};
-    mDNSResponder   = applePackage "mDNSResponder"     "macos-10.14.1"     "TODO" {};
-    objc4           = applePackage "objc4"             "macos-10.14.1"     "TODO" {};
-    ppp             = applePackage "ppp"               "macos-10.14.1"     "TODO" {};
-    removefile      = applePackage "removefile"        "macos-10.14.1"     "TODO" {};
-    Security        = applePackage "Security"          "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
-    xnu             = applePackage "xnu"               "macos-10.14.1"     "TODO" {};
-    Librpcsvc       = applePackage "Librpcsvc"         "macos-10.14.1"     "TODO" {};
-    adv_cmds        = applePackage "adv_cmds/xcode.nix" "macos-10.14.1"    "TODO" {};
-    basic_cmds      = applePackage "basic_cmds"        "macos-10.14.1"     "TODO" {};
-    developer_cmds  = applePackage "developer_cmds"    "dev-tools-10.1"    "TODO" {};
-    diskdev_cmds    = applePackage "diskdev_cmds"      "macos-10.14.1"     "TODO" {};
-    network_cmds    = applePackage "network_cmds"      "macos-10.14.1"     "TODO" {};
-    file_cmds       = applePackage "file_cmds"         "macos-10.14.1"     "TODO" {};
-    shell_cmds      = applePackage "shell_cmds"        "macos-10.14.1"     "TODO" {};
-    system_cmds     = applePackage "system_cmds"       "macos-10.14.1"     "TODO" {};
-    text_cmds       = applePackage "text_cmds"         "macos-10.14.1"     "TODO" {};
-    top             = applePackage "top"               "macos-10.14.1"     "TODO" {};
-    PowerManagement = applePackage "PowerManagement"   "macos-10.14.1"     "TODO" {};
+    Libc_old        = applePackage "Libc/825_40_1.nix"  "osx-10.8.5"     "0xsx1im52gwlmcrv4lnhhhn9dyk5ci6g27k6yvibn9vj8fzjxwcf" {};
+    libclosure      = applePackage "libclosure"         "macos-10.14.1"  "0fjbj2f0g1v078l3dmqvbi4csbjk4njkvr8wznbxr180ip2gki80" {};
+    libdispatch     = applePackage "libdispatch"        "macos-10.14.1"  "1qshl1qmyqsjn4zm7mmaq5f922y4xqxg6hwmwxjxkd3v88gf78xw" {};
+    libiconv        = applePackage "libiconv"           "macos-10.14.1"  "1kknbbfff9mrf5p5h94h0xk81k4b38mrkrmg82bz6iafznw359q8" {};
+    Libinfo         = applePackage "Libinfo"            "macos-10.14.1"  "1ih9ici8dc786xaaj5qi00vhc8i5ndmkdlg0a6pr4rrpdabirw3y" {};
+    Libm            = applePackage "Libm"               "osx-10.7.4"     "02sd82ig2jvvyyfschmb4gpz6psnizri8sh6i982v341x6y4ysl7" {};
+    Libnotify       = applePackage "Libnotify"          "macos-10.14.1"  "04s7rmdny624nv9vi5jha5wfhi6snp7yim2vlny83sbplz5g634y" {};
+    libplatform     = applePackage "libplatform"        "macos-10.14.1"  "0dhxm8l1ha09sfcj2lav0lc733finr2cbhrdm45g38vhfl3nn7nx" {};
+    libpthread      = applePackage "libpthread"         "macos-10.14.1"  "008h68rqfagfgm8vg0f9v92jdj7gp5g5i5jhv33a75zb5h696kw9" {};
+    libresolv       = applePackage "libresolv"          "macos-10.14.1"  "04qbxkpsiv06ximsdjkm0rraa34l5g9x5cvkzrfsfv6vd3vma2mb" {};
+    Libsystem       = applePackage "Libsystem"          "macos-10.14.1"  "169v478dh8zk3l7yy8miim5is2984j615qlcb3ba0lra1drgcd0n" {};
+    libutil         = applePackage "libutil"            "macos-10.14.1"  "17bbaic7hpmdh653z5958qjaq2yrh0srrn5pha2n578ary4ghcwa" {};
+    libutil-new     = applePackage "libutil/new.nix"    "macos-10.14.1"  "17bbaic7hpmdh653z5958qjaq2yrh0srrn5pha2n578ary4ghcwa" {};
+    libunwind       = applePackage "libunwind"          "macos-10.14.1"  "0zadcp5gsjs8sxib9zy8k680zl1lbzf6vllwn5vb6gm3ayrgr82w" {};
+    mDNSResponder   = applePackage "mDNSResponder"      "macos-10.14.1"  "187mnglgdawass83jpp4nrx0c6g3xp8hl2c0rd91bszmvgbv8xz7" {};
+    objc4           = applePackage "objc4"              "macos-10.14.1"  "0171cw7c011f8g2m1di2vjh59gy84x5dbpykax12svh7ji29r4yn" {};
+    ppp             = applePackage "ppp"                "macos-10.14.1"  "00g0q0v7j10qqi0dzsicvbxk3ax9hy5j5x7kwqwrysx4kvvxs2i9" {};
+    removefile      = applePackage "removefile"         "macos-10.14.1"  "096rxlzp1wdprnwqcm4pblx3p9frmiqwp3aacvi9hcdb86fzjkms" {};
+    Security        = applePackage "Security"           "macos-10.14.1"  "1il04i7kq1gyls7rb2rvkdw181dpgf5pnx02z9pp5mf4g34n1sqb" {};
+    xnu             = applePackage "xnu"                "macos-10.14.1"  "1szlwx53mk7w2ic7qzvi3cz25zcrhiwq6j7g2yr34i7xmimzd967" {};
+    Librpcsvc       = applePackage "Librpcsvc"          "macos-10.14.1"  "1zwfwcl9irxl1dlnf2b4v30vdybp0p0r6n6g1pd14zbdci1jcg2k" {};
+    adv_cmds        = applePackage "adv_cmds/xcode.nix" "macos-10.14.1"  "10w01vds4k70rm1v6cv31kxzjkqc0xycz78xvlhylgp184jnxgk8" {};
+    basic_cmds      = applePackage "basic_cmds"         "macos-10.14.1"  "0hvab4b1v5q2x134hdkal0rmz5gsdqyki1vb0dbw4py1bqf0yaw9" {};
+    developer_cmds  = applePackage "developer_cmds"     "dev-tools-10.1" "0q08m4cxxwph7gxqravmx13l418p1i050bd46zwksn9j9zpw9mlr" {};
+    diskdev_cmds    = applePackage "diskdev_cmds"       "macos-10.14.1"  "01jh3pdc46sah5wrny708i00mi30xxz2k4cp6g1rf7cs43rc1cx9" {};
+    network_cmds    = applePackage "network_cmds"       "macos-10.14.1"  "17v1yzlwj5pgk79kpzm2sa2xxcrzbx1r1l323nf4j7mghqlqnn90" {};
+    file_cmds       = applePackage "file_cmds"          "macos-10.14.1"  "1n73pwmkqvh5waj2dwabal87b3xvipdy367j3yc7ci7ypxyg1mdx" {};
+    shell_cmds      = applePackage "shell_cmds"         "macos-10.14.1"  "0yahpq873im8j5crh91ryya5glm675v17b4ykcz7wjyzz1d6a7lp" {};
+    system_cmds     = applePackage "system_cmds"        "macos-10.14.1"  "1g8asbf2hjg2izlab1xqj8h8gzy7n4ak3hzll12wyk484712dhcc" {};
+    text_cmds       = applePackage "text_cmds"          "macos-10.14.1"  "1f93m7dd0ghqb2hwh905mjhzblyfr7dwffw98xhgmv1mfdnigxg0" {};
+    top             = applePackage "top"                "macos-10.14.1"  "07yc3gkazzbdmag0297qm1favsvzb8kwwnk9pr467a1xjpchbl1m" {};
+    PowerManagement = applePackage "PowerManagement"    "macos-10.14.1"  "09559gy2sq6272hh2j0v6cf8fyrz2yw3jm73h2spgvqa9927cmaa" {};
 
-    security_systemkeychain = applePackage "security_systemkeychain" "osx-10.10.5" "0xviskdgxsail15npi0billyiysvljlmg38mmhnr7qi4ymnnjr90" {};
+    security_systemkeychain = applePackage "security_systemkeychain" "macos-10.14.1" "0xviskdgxsail15npi0billyiysvljlmg38mmhnr7qi4ymnnjr90" {};
 
-    libsecurity_apple_csp      = libsecPackage "libsecurity_apple_csp"      "osx-10.7.5" "1ngyn1ik27n4x981px3kfd1z1n8zx7r5w812b6qfjpy5nw4h746w" {};
-    libsecurity_apple_cspdl    = libsecPackage "libsecurity_apple_cspdl"    "osx-10.7.5" "1svqa5fhw7p7njzf8bzg7zgc5776aqjhdbnlhpwmr5hmz5i0x8r7" {};
-    libsecurity_apple_file_dl  = libsecPackage "libsecurity_apple_file_dl"  "osx-10.7.5" "1dfqani3n135i3iqmafc1k9awmz6s0a78zifhk15rx5a8ps870bl" {};
-    libsecurity_apple_x509_cl  = libsecPackage "libsecurity_apple_x509_cl"  "osx-10.7.5" "1gji2i080560s08k1nigsla1zdmi6slyv97xaj5vqxjpxb0g1xf5" {};
-    libsecurity_apple_x509_tp  = libsecPackage "libsecurity_apple_x509_tp"  "osx-10.7.5" "1bsms3nvi62wbvjviwjhjhzhylad8g6vmvlj3ngd0wyd0ywxrs46" {};
-    libsecurity_asn1           = libsecPackage "libsecurity_asn1"           "osx-10.7.5" "0i8aakjxdfj0lqcgqmbip32g7r4h57xhs8w0sxfvfl45q22s782w" {};
-    libsecurity_cdsa_client    = libsecPackage "libsecurity_cdsa_client"    "osx-10.7.5" "127jxnypkycy8zqwicfv333h11318m00gd37jnswbrpg44xd1wdy" {};
-    libsecurity_cdsa_plugin    = libsecPackage "libsecurity_cdsa_plugin"    "osx-10.7.5" "0ifmx85rs51i7zjm015s8kc2dqyrlvbr39lw9xzxgd2ds33i4lfj" {};
-    libsecurity_cdsa_utilities = libsecPackage "libsecurity_cdsa_utilities" "osx-10.7.5" "1kzsl0prvfa8a0m3j3pcxq06aix1csgayd3lzx27iqg84c8mhzan" {};
-    libsecurity_cdsa_utils     = libsecPackage "libsecurity_cdsa_utils"     "osx-10.7.5" "0q55jizav6n0lkj7lcmcr2mjdhnbnnn525fa9ipwgvzbspihw0g6" {};
-    libsecurity_codesigning    = libsecPackage "libsecurity_codesigning"    "osx-10.7.5" "0vf5nj2g383b4hknlp51qll5pm8z4qbf56dnc16n3wm8gj82iasy" {};
-    libsecurity_cssm           = libsecPackage "libsecurity_cssm"           "osx-10.7.5" "0l6ia533bhr8kqp2wa712bnzzzisif3kbn7h3bzzf4nps4wmwzn4" {};
-    libsecurity_filedb         = libsecPackage "libsecurity_filedb"         "osx-10.7.5" "1r0ik95xapdl6l2lhd079vpq41jjgshz2hqb8490gpy5wyc49cxb" {};
-    libsecurity_keychain       = libsecPackage "libsecurity_keychain"       "osx-10.7.5" "15wf2slcgyns61kk7jndgm9h22vidyphh9x15x8viyprra9bkhja" {};
-    libsecurity_mds            = libsecPackage "libsecurity_mds"            "osx-10.7.5" "0vin5hnzvkx2rdzaaj2gxmx38amxlyh6j24a8gc22y09d74p5lzs" {};
-    libsecurity_ocspd          = libsecPackage "libsecurity_ocspd"          "osx-10.7.5" "1bxzpihc6w0ji4x8810a4lfkq83787yhjl60xm24bv1prhqcm73b" {};
-    libsecurity_pkcs12         = libsecPackage "libsecurity_pkcs12"         "osx-10.7.5" "1yq8p2sp39q40fxshb256b7jn9lvmpymgpm8yz9kqrf980xddgsg" {};
-    libsecurity_sd_cspdl       = libsecPackage "libsecurity_sd_cspdl"       "osx-10.7.5" "10v76xycfnvz1n0zqfbwn3yh4w880lbssqhkn23iim3ihxgm5pbd" {};
-    libsecurity_utilities      = libsecPackage "libsecurity_utilities"      "osx-10.7.5" "0ayycfy9jm0n0c7ih9f3m69ynh8hs80v8yicq47aa1h9wclbxg8r" {};
-    libsecurityd               = libsecPackage "libsecurityd"               "osx-10.7.5" "1ywm2qj8l7rhaxy5biwxsyavd0d09d4bzchm03nlvwl313p2747x" {};
-    security_dotmac_tp         = libsecPackage "security_dotmac_tp"         "osx-10.9.5" "1l4fi9qhrghj0pkvywi8da22bh06c5bv3l40a621b5g258na50pl" {};
+    libsecurity_apple_csp      = libsecPackage "libsecurity_apple_csp"      "osx-10.7.5"    "1ngyn1ik27n4x981px3kfd1z1n8zx7r5w812b6qfjpy5nw4h746w" {};
+    libsecurity_apple_cspdl    = libsecPackage "libsecurity_apple_cspdl"    "osx-10.7.5"    "1svqa5fhw7p7njzf8bzg7zgc5776aqjhdbnlhpwmr5hmz5i0x8r7" {};
+    libsecurity_apple_file_dl  = libsecPackage "libsecurity_apple_file_dl"  "osx-10.7.5"    "1dfqani3n135i3iqmafc1k9awmz6s0a78zifhk15rx5a8ps870bl" {};
+    libsecurity_apple_x509_cl  = libsecPackage "libsecurity_apple_x509_cl"  "osx-10.7.5"    "1gji2i080560s08k1nigsla1zdmi6slyv97xaj5vqxjpxb0g1xf5" {};
+    libsecurity_apple_x509_tp  = libsecPackage "libsecurity_apple_x509_tp"  "osx-10.7.5"    "1bsms3nvi62wbvjviwjhjhzhylad8g6vmvlj3ngd0wyd0ywxrs46" {};
+    libsecurity_asn1           = libsecPackage "libsecurity_asn1"           "osx-10.7.5"    "0i8aakjxdfj0lqcgqmbip32g7r4h57xhs8w0sxfvfl45q22s782w" {};
+    libsecurity_cdsa_client    = libsecPackage "libsecurity_cdsa_client"    "osx-10.7.5"    "127jxnypkycy8zqwicfv333h11318m00gd37jnswbrpg44xd1wdy" {};
+    libsecurity_cdsa_plugin    = libsecPackage "libsecurity_cdsa_plugin"    "osx-10.7.5"    "0ifmx85rs51i7zjm015s8kc2dqyrlvbr39lw9xzxgd2ds33i4lfj" {};
+    libsecurity_cdsa_utilities = libsecPackage "libsecurity_cdsa_utilities" "osx-10.7.5"    "1kzsl0prvfa8a0m3j3pcxq06aix1csgayd3lzx27iqg84c8mhzan" {};
+    libsecurity_cdsa_utils     = libsecPackage "libsecurity_cdsa_utils"     "osx-10.7.5"    "0q55jizav6n0lkj7lcmcr2mjdhnbnnn525fa9ipwgvzbspihw0g6" {};
+    libsecurity_codesigning    = libsecPackage "libsecurity_codesigning"    "osx-10.7.5"    "0vf5nj2g383b4hknlp51qll5pm8z4qbf56dnc16n3wm8gj82iasy" {};
+    libsecurity_cssm           = libsecPackage "libsecurity_cssm"           "osx-10.7.5"    "0l6ia533bhr8kqp2wa712bnzzzisif3kbn7h3bzzf4nps4wmwzn4" {};
+    libsecurity_filedb         = libsecPackage "libsecurity_filedb"         "osx-10.7.5"    "1r0ik95xapdl6l2lhd079vpq41jjgshz2hqb8490gpy5wyc49cxb" {};
+    libsecurity_keychain       = libsecPackage "libsecurity_keychain"       "osx-10.7.5"    "15wf2slcgyns61kk7jndgm9h22vidyphh9x15x8viyprra9bkhja" {};
+    libsecurity_mds            = libsecPackage "libsecurity_mds"            "osx-10.7.5"    "0vin5hnzvkx2rdzaaj2gxmx38amxlyh6j24a8gc22y09d74p5lzs" {};
+    libsecurity_ocspd          = libsecPackage "libsecurity_ocspd"          "osx-10.7.5"    "1bxzpihc6w0ji4x8810a4lfkq83787yhjl60xm24bv1prhqcm73b" {};
+    libsecurity_pkcs12         = libsecPackage "libsecurity_pkcs12"         "osx-10.7.5"    "1yq8p2sp39q40fxshb256b7jn9lvmpymgpm8yz9kqrf980xddgsg" {};
+    libsecurity_sd_cspdl       = libsecPackage "libsecurity_sd_cspdl"       "osx-10.7.5"    "10v76xycfnvz1n0zqfbwn3yh4w880lbssqhkn23iim3ihxgm5pbd" {};
+    libsecurity_utilities      = libsecPackage "libsecurity_utilities"      "osx-10.7.5"    "0ayycfy9jm0n0c7ih9f3m69ynh8hs80v8yicq47aa1h9wclbxg8r" {};
+    libsecurityd               = libsecPackage "libsecurityd"               "osx-10.7.5"    "1ywm2qj8l7rhaxy5biwxsyavd0d09d4bzchm03nlvwl313p2747x" {};
+    security_dotmac_tp         = libsecPackage "security_dotmac_tp"         "macos-10.12.6" "1l4fi9qhrghj0pkvywi8da22bh06c5bv3l40a621b5g258na50pl" {};
   };
 in packages
