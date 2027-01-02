From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libation: 14.3.7 -> 14.6.1
Date: Sat, 02 Jan 2027 15:38:04 +0000
Message-ID: <610659.patch.3ca09b9966d8@nixpkgs.nixlore.dev>
In-Reply-To: <610659@nixpkgs.nixlore.dev>
References: <610659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610659/commits/3ca09b9966d8b0f7f58d426d8209b95112a89a01
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 503 ++++++++-------------------
 pkgs/by-name/li/libation/package.nix |  14 +-
 2 files changed, 159 insertions(+), 358 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index ca2579238bb0..59eb797c71a9 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -1,13 +1,13 @@
 [
   {
     "pname": "AAXClean",
-    "version": "3.3.2",
-    "hash": "sha256-DQ4ASYVNm651T3NJ9hYcFbcrpdJpa1yGA8Pqz7s7JKY="
+    "version": "3.3.3",
+    "hash": "sha256-/T0Vc6iVcDPOZ50sKNQHaNUwhJfsaJzo0yzJmV3axHk="
   },
   {
     "pname": "AAXClean.Codecs",
-    "version": "3.3.2",
-    "hash": "sha256-7yHqI78AlkguFhR9YCqfctPWTW5gUJY6o2fEDqju3xk="
+    "version": "3.3.3",
+    "hash": "sha256-7dwpxQ/bsd1QmFcwsQa+aNG5zQ+vsnG4CWRUYOghlAI="
   },
   {
     "pname": "AudibleApi",
@@ -31,8 +31,8 @@
   },
   {
     "pname": "Avalonia",
-    "version": "12.2.1",
-    "hash": "sha256-Xq/hjYa4V37iPZ5bEsuR3CBcB9gM8N8tB0ACcMrjhH4="
+    "version": "12.2.2",
+    "hash": "sha256-DBYh3iWVyDBt2hhUvrhGjdEkVqArHwa580A8t0xSufA="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -46,8 +46,8 @@
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "12.2.1",
-    "hash": "sha256-2MP8LVERcjlIXA7Fce9IM2Q2a4Gt97TZBQR/NZWmMOw="
+    "version": "12.2.2",
+    "hash": "sha256-Gsn0wAWf0vIVI4EgFEEQ0CN52EI0Fz8Z41RuRvEEenE="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
@@ -61,53 +61,53 @@
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.2.1",
-    "hash": "sha256-wqA10ZOzkRiKizs6HZQQWYJq8uAPmh8i1WFhLbRPP4c="
+    "version": "12.2.2",
+    "hash": "sha256-7BAqTyvAgig7FqIHqH+e/BUolzc+UGl2Ji6Ge/s0am4="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.2.1",
-    "hash": "sha256-GE6MERQx0F0ZpMPpXwCdPumuHLyQHv9H5IZZjky63bQ="
+    "version": "12.2.2",
+    "hash": "sha256-jvpIxAO8TWxt9eSHBHzdWMJJGJqUfsrzNIQB4ol8GXc="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.2.1",
-    "hash": "sha256-Xfvt8otXb/D7x27qN1Y51PU57KnSLL855IDrOfgswlw="
+    "version": "12.2.2",
+    "hash": "sha256-QMWPrZCg3QUCddgSTwwx4Jq+2M3MBcljMrQhtD5dcx8="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.2.1",
-    "hash": "sha256-Oqb+8itsd7Gwsap+l9sYZGFdYlm+5VrLRJQ8+/avCiY="
+    "version": "12.2.2",
+    "hash": "sha256-4J4a6l73h5waq4vTGscc5TP//Ff7q5gMbAn3Pu/1yI4="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.2.1",
-    "hash": "sha256-sugP36Hla1GwhxqeDWtTAAeBSmROeaaX0TkF0lyDNGo="
+    "version": "12.2.2",
+    "hash": "sha256-s1y6qIKGteQdR6E1ridcM/OFZ8o7P9+YLuKr63hytww="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.2.1",
-    "hash": "sha256-rybohX1rsTD4HJ2E+ajxzLRqrupzbGhpQzRTUXE4QoE="
+    "version": "12.2.2",
+    "hash": "sha256-AeJ1RJPEiGTl46HIvERd+A5MMsso0T91TOc2L0LgxfE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.2.1",
-    "hash": "sha256-8tBzJTxn9267xM7nSQ4rBkSsdtikgI6SsX7FvAJ7rzA="
+    "version": "12.2.2",
+    "hash": "sha256-hKujOMJDyERG6zcRv5wgp3qzQHLAyOIoiZUsKfh2JzE="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.2.1",
-    "hash": "sha256-Njc2ebRUO97CCpBZGTdVvVjVmGxRSBDhMHdGHYmeCXo="
+    "version": "12.2.2",
+    "hash": "sha256-cOUzle6CrifexOZ2LuqZ6V0Jt8chd1+imgRjI4gW5co="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.2.1",
-    "hash": "sha256-rGK0l1H+yYCEkb96Vqrti3Z5Eb6i13MB5/K/7ZnOZpk="
+    "version": "12.2.2",
+    "hash": "sha256-/KsvdCgQgzD73mEMn+Ac0WH/kfPM9ZiHiFfIgGAswMQ="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.2.1",
-    "hash": "sha256-MQVgq2eprf15dTweJzKl4Skl5h24oNJeBGPBCXfNXDE="
+    "version": "12.2.2",
+    "hash": "sha256-Ex77uW7KpjajlS54/4vsIrL7pZPfKbmxKUPwPZp4NFQ="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -141,8 +141,8 @@
   },
   {
     "pname": "Dinah.EntityFrameworkCore",
-    "version": "11.0.1.1",
-    "hash": "sha256-wbqRL1dPobNmTTxfHFdqK6cX6QTsRZUDvDXtk1ikMNo="
+    "version": "11.1.2",
+    "hash": "sha256-8xkD8g3kPYcMda/UmLSMxBpBCNX1DRpNdvrHg1KND7s="
   },
   {
     "pname": "DocumentFormat.OpenXml",
@@ -166,8 +166,8 @@
   },
   {
     "pname": "Google.Protobuf",
-    "version": "3.36.2",
-    "hash": "sha256-EYJZDbF1+QV3B4V6HfSLIXIm0HMnFs01P6SqRoPTjcs="
+    "version": "3.37.1",
+    "hash": "sha256-ZxdlolHA/Vm+1wgVE6mLxuSR5/IZn6Egr/2HF0KGoV4="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -199,10 +199,15 @@
     "version": "2.14.1",
     "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
   },
+  {
+    "pname": "Humanizer.Core",
+    "version": "3.0.10",
+    "hash": "sha256-mflSENjDof1Av9M9RLGEQcl4V4keVfH3qIxy/uxJ6FE="
+  },
   {
     "pname": "LuceneNet303r2",
-    "version": "3.0.3.11",
-    "hash": "sha256-Nb0lWXx2oRaKz3fTJ+Y5VUKFDsXQjIWSOqvEiE6orq4="
+    "version": "3.0.3.13",
+    "hash": "sha256-uGRc+dGYh+9uw70SFD2PwcxBlbpVX2D3vuMUPYAcXbg="
   },
   {
     "pname": "MicroCom.Runtime",
@@ -211,158 +216,118 @@
   },
   {
     "pname": "Microsoft.Build.Framework",
-    "version": "17.11.31",
-    "hash": "sha256-YS4oASrmC5dmZrx5JPS7SfKmUpIJErlUpVDsU3VrfFE="
+    "version": "17.11.48",
+    "hash": "sha256-aGt5pBTpQxxPT+UYlone+8jQJQIEVAAtgy0ygifwFaw="
   },
   {
     "pname": "Microsoft.Build.Framework",
-    "version": "18.0.2",
-    "hash": "sha256-fO31KAdDs2J0RUYD1ov9UB3ucsbALan7K0YdWW+yg7A="
+    "version": "18.9.6",
+    "hash": "sha256-SfI7oblzSF+GgTbto5QGG7idQnwa+RKg//oMlgcuYJ0="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "3.11.0",
-    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
+    "version": "5.9.0-1.26328.17",
+    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.0.0",
-    "hash": "sha256-g4ALvBSNyHEmSb1l5TFtWW7zEkiRmhqLx4XWZu9sr2U="
+    "version": "5.9.0",
+    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.0.0",
-    "hash": "sha256-ctBCkQGFpH/xT5rRE3xibu9YxPD108RuC4a4Z25koG8="
+    "version": "5.9.0",
+    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
-    "version": "5.0.0",
-    "hash": "sha256-yWVcLt/f2CouOfFy966glGdtSFy+RcgrU1dd9UtlL/Q="
+    "version": "5.9.0",
+    "hash": "sha256-9WizfN0kN3GU/yDlF5aNrof5rcAwj1kkpjvFmi/Iba8="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
-    "version": "5.0.0",
-    "hash": "sha256-Bir5e1gEhgQQ6upQmVKQHAKLRfenAu60DAzNupNnZsQ="
+    "version": "5.9.0",
+    "hash": "sha256-+H8ST1fRd7NMoxaOEr8XgQUASM/ehOoOnjIH38HVkh4="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Workspaces.MSBuild",
-    "version": "5.0.0",
-    "hash": "sha256-+58+iqTayTiE0pDaog1U8mjaDA8bNNDLA8gjCQZZudo="
+    "version": "5.9.0",
+    "hash": "sha256-L4y0KCb0jjPcDhjBrqTM1+8MmiCES/3aNmWnYsRJ7xE="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "10.0.14",
-    "hash": "sha256-3wgo44YaHgJAyaPsGJHNwZQs3Ee2HI0vs2ziVC8CsJI="
-  },
-  {
-    "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.11",
-    "hash": "sha256-j+DNpi5fd077QGMKu09LKD3fV5qWmswsuypp+s5gH/0="
+    "version": "11.0.1",
+    "hash": "sha256-S/73Um6d+9btynp2LhHehQEnrr/uO6OUZWlIhTKHZ8I="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.14",
-    "hash": "sha256-ISn7Cc7bF8HUlSniBR5cWsJe3nhS4WvSJlvk0WoVZuU="
+    "version": "11.0.0",
+    "hash": "sha256-0YHZDurCCzU7jSmx+rf2izYoC/i2qLzcS1yFg6QpnpY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.4",
-    "hash": "sha256-V3Vwl1MtVMRTPo7a9lAgs6UaeMnFV3eEsKnLyPaPMHA="
-  },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-F4Cp4dWQx3MXPu2MKaWI8H7JIoTP8J8gTfgex3N6QTU="
+    "version": "11.0.1",
+    "hash": "sha256-K2KGDGwOt+Zq67L2LC1tn2c61wBpRpHLf9uUkoJrE2E="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-MNijMSsCCksBDQPfMFvEVFZbmRJUoZy4l10V+82Ysmo="
+    "version": "11.0.0",
+    "hash": "sha256-eVTbL1vHTXiywiLCbJvb5zUduRHgiG5IFg2YThE9Q4w="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.4",
-    "hash": "sha256-so4y7Wrp/oWhQ7wd1rK9ha9GtPme1l5H8SrQz7sf8MQ="
-  },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.11",
-    "hash": "sha256-WX2Z7E3wYXDfQ032C33ebQpbfD8WbuFbL/yU8XBEw7c="
+    "version": "11.0.1",
+    "hash": "sha256-HwcnRTMDni4WkSrQVP1LwXtC19AvC3gbPJOHZWqVQGs="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.14",
-    "hash": "sha256-hJePLMTRCBELmZgMaiYK1GC8nJzpSDOLHLDrJIhltRk="
+    "version": "11.0.0",
+    "hash": "sha256-b4LdqlF+EWiPTxyh7hD1S/V9HkT/3e2PgyXbniRps80="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.4",
-    "hash": "sha256-Wed75M4RdQ7bCUWSc+q/0YqL6R5CrIZ2X0t/LpU7ZZA="
+    "version": "11.0.1",
+    "hash": "sha256-ZClbB2R2Z1v0FM5vG0cq3N0cuWesTD0dC2nTLRFNhvA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "10.0.14",
-    "hash": "sha256-/PHTATJ/YavLh5SrhJ3nd7WScttUYsTU5wOVa2ibPeY="
-  },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.11",
-    "hash": "sha256-aMfOqNSXcSk9yJnzWig0+Zk8pBl2/Z9Fw6GxmfTlsMM="
+    "version": "11.0.1",
+    "hash": "sha256-/dvs5lMiAiaEdUVeLC5JnYe+XMvRDp7bx/N6Qr6XsaU="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.14",
-    "hash": "sha256-Ra56SY6M7ANJtS07ND72T4rQRWgEEkIJdD9Oow4YY70="
+    "version": "11.0.0",
+    "hash": "sha256-Jzm7X9/GCK7GnWqk6bv2ZenWdVF5QO/dq0gV+zGXoKc="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.4",
-    "hash": "sha256-WwGoCwNxDXyqfBvUX9fGa/6X+yiDBuE7hf3csU78+Os="
+    "version": "11.0.1",
+    "hash": "sha256-QhMJn8DU1TQunUwC8ncBGiFxPANEdB1WZ2JMrHlLaQQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite",
-    "version": "10.0.14",
-    "hash": "sha256-01KKAksBgR1BSEGgzR6a3WO1UGzGkcDqffaSxHAUMuo="
+    "version": "11.0.1",
+    "hash": "sha256-6KLo4bOti1cdhab6Nbu0GB5RASbm0k1vzbHryS1+CJg="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
-    "version": "10.0.14",
-    "hash": "sha256-rNY8ZHtcJjJSb5Vp1p7ijvwUI/YaJZESWyr/asI42Sg="
+    "version": "11.0.1",
+    "hash": "sha256-ZOtJsYrJzp9NYMcSIsjdt1xqk8DdUjCk7ucPzpvhN0I="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Tools",
-    "version": "10.0.14",
-    "hash": "sha256-HqCW22b9WTsekql5Int3LOY2u7SsubRpdD+9c3/g75A="
-  },
-  {
-    "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-K+XFw6cOVFHCsHc4r9/c6gKWgu90Zq+EHeZkFVOABEs="
-  },
-  {
-    "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.11",
-    "hash": "sha256-1LXlZK3RnwIxdFqG+8BH0+lc7NhKjA99xN2fe/nIq2I="
+    "version": "11.0.1",
+    "hash": "sha256-QkF7MIS6mOTlDtvyofj1exSAucc24N2XqKZ9Iac1xYg="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.14",
-    "hash": "sha256-MWPEjHpOVA+P4EiLnOBKaflAx9UY90XGVTMQozlO3m8="
+    "version": "11.0.0",
+    "hash": "sha256-ujn4IPYOIxYoPH63+MXQoFQm2bjTr9bwWy0ZQbh288o="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.4",
-    "hash": "sha256-+0sK/vSyB4KFC9kliECROfK1WaiWwlRrhLpi03pT+3w="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.0",
-    "hash": "sha256-MsLskVPpkCvov5+DWIaALCt1qfRRX4u228eHxvpE0dg="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.11",
-    "hash": "sha256-hhXsutV4pzMdy8CCG12Pqh4jV/emiQsuWUl1WpClZOs="
+    "version": "11.0.1",
+    "hash": "sha256-Hehwww+G5wGWTq37nfeuuEiyQWYveB2yD5anZJ3v95Y="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -370,205 +335,80 @@
     "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-GcgrnTAieCV7AVT13zyOjfwwL86e99iiO/MiMOxPGG0="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-gx/afsc4v9zRAUPsiySt6BcZVSMc9QJE4vqJMQpiOPk="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-lsCkICXAFxXnAqGv4i0L0UMEqO8vjmXIy6ZuhellwO0="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.4",
-    "hash": "sha256-bvEQLGSOpJHKdPD6kd59IIi4x57lKapVMgOORtcjJPs="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "11.0.0",
-    "hash": "sha256-QI6W7Q7AGcnKVO8rMMesnekebcBmKMVoHSqXYcGL2Fs="
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "11.0.1",
+    "hash": "sha256-xr3LHVxMCaOTxrn4R951GAuDbl/vgVo4CdB4fNXBVxk="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.0",
-    "hash": "sha256-YSiWoA3VQR22k6+bSEAUqeG7UDzZlJfHWDTubUO5V8U="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "10.0.11",
-    "hash": "sha256-U1Sfq/12RMtjKau0bwR8emdja0JfW+N+lgIi+du4yAo="
-  },
-  {
-    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
     "version": "11.0.0",
-    "hash": "sha256-ZNtNNv3NOzdlEWuSLrKeX6zg9bDoPfuTqOonreX9xPg="
+    "hash": "sha256-JkEtdLlcdP1W95Zp1G+UGFg0X0yvGrmx24pCpraMLck="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "10.0.11",
-    "hash": "sha256-kd/4oufTKaitTqzHoZg8OQ0PZS9OOWI3tKFJiVW4KrY="
+    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
+    "version": "11.0.1",
+    "hash": "sha256-y2yeZlERBOewFFpyXmdFXqSCsgEq/DhFGyWJby08OWI="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "11.0.0",
-    "hash": "sha256-b42q3Ku4qqvpBBYwMqoKzKcA+gnyVQbqZFFOqN1SlAY="
+    "version": "11.0.1",
+    "hash": "sha256-nySJniBb/uol8p1/2U6ydN3HM5tEhC9MBAqqjZhmWHI="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.14",
-    "hash": "sha256-EU4Bk0tjcAnVW009aOsGoi6xtv/75w2wlEJ2OP53LUk="
+    "version": "10.0.1",
+    "hash": "sha256-RKOB+zPrtQNUbJY/1jR54rKOM8KHPgynPExxugku3I8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "9.0.0",
-    "hash": "sha256-dAH52PPlTLn7X+1aI/7npdrDzMEFPMXRv4isV1a+14k="
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-9iodXP39YqgxomnOPOxd/mzbG0JfOSXzFoNU3omT2Ps="
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-eaweSAmGYrBSKR5eCCnTf476Zae1RCfsEFQWmVlcrd8="
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.0",
-    "hash": "sha256-CncVwkKZ5CsIG2O0+OM9qXuYXh3p6UGyueTHSLDVL+c="
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.0",
-    "hash": "sha256-oCcIjmwH8H0n9bT3wQBWdotMvYuoiazfiKrXAs2bLiI="
+    "version": "11.0.1",
+    "hash": "sha256-4HZbSrFdwkcVsAnoKHtzu/lfrquEm5QB7/R1lNiA7uk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.14",
-    "hash": "sha256-2O39+CABDxPH3+nlb4+6eMuubsQabp/y1UV/Eia95iE="
-  },
-  {
-    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-4NmJ1/Fgbn45wcD8iy0wV0aU//mCsrcwmLmzHpwJGqU="
-  },
-  {
-    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
     "version": "11.0.0",
-    "hash": "sha256-1ZoOQy8EWgSpHWMhnFps+aFcLmj2ClOjWpfSDLxFi4Q="
+    "hash": "sha256-vWDTHBJrPPM89Hs5HduvSy3Y5BxJPpLvvJDvWXaHRkM="
   },
   {
-    "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "10.0.11",
-    "hash": "sha256-XKXZuA0PDC+bNOKU9PJXs7uazkSaw0GrMShVbk6VdWA="
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "11.0.1",
+    "hash": "sha256-HUbCNlyrGyZHHgs2D1T9qyIW6btyUA8nda4Y+yx7Mao="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "11.0.0",
-    "hash": "sha256-3ep3iK+se6WHMLH8kI87ut6jgLFp57HCmujXtiTxqZY="
-  },
-  {
-    "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "10.0.11",
-    "hash": "sha256-PhOghJRLqX//zef4FTRk4uKIq0v2Kx04J2FusJgOw0o="
+    "version": "11.0.1",
+    "hash": "sha256-XgfuG/AKZugYLt2tMNw1nuskLAUUpW80czJEXg++zvE="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "11.0.0",
-    "hash": "sha256-MLzCIE2cJ3VmYgWOlAxuZl1H6GtG3syqWthEeR/t5Ug="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.11",
-    "hash": "sha256-K8MjBeYsxUdOyY5+QryOojGfc4AkE/FHqrx5MxSuZhU="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.14",
-    "hash": "sha256-/cSTTzhXSCwqHP/UnB0L9ALxCxGwCTOm/GIugbUlJHQ="
+    "version": "11.0.1",
+    "hash": "sha256-9jb1nV78nmttLeaR4Fd5OZvMC47ZdvxsaoAV0K9FcV8="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.4",
-    "hash": "sha256-eneXBu83dGBiWMFabheGFPYiZJQ+WMewG6bTs2oJ7RA="
+    "version": "10.0.1",
+    "hash": "sha256-zuLP3SIpCToMOlIPOEv3Kq8y/minecd8k8GSkxFo13E="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "9.0.0",
-    "hash": "sha256-kR16c+N8nQrWeYLajqnXPg7RiXjZMSFLnKLEs4VfjcM="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-pKLCc8ewhBGk6tCwvMXhrDwDEsobttL41pxWSNALF+A="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.0",
-    "hash": "sha256-iBTs9twjWXFeERt4CErkIIcoJZU1jrd1RWCI8V5j7KU="
-  },
-  {
-    "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.14",
-    "hash": "sha256-KpSvWLe9KPlz2mOI4KQoHWjUbvwZLy7ptm4pV2GY6Cs="
-  },
-  {
-    "pname": "Microsoft.Extensions.Options",
-    "version": "9.0.0",
-    "hash": "sha256-DT5euAQY/ItB5LPI8WIp6Dnd0lSvBRP35vFkOXC68ck="
-  },
-  {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.0",
-    "hash": "sha256-Dup08KcptLjlnpN5t5//+p4n8FUTgRAq4n/w1s6us+I="
-  },
-  {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.11",
-    "hash": "sha256-4z+bHf8r4cFzX2VwW3HdZ44yBjZpfhYzlgzkdpbS7o0="
-  },
-  {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.14",
-    "hash": "sha256-8u1dXFbG/Uzw5CN9oSHnbz0Ukulj83eW1cXi3Gh+7iw="
-  },
-  {
-    "pname": "Microsoft.Extensions.Primitives",
     "version": "11.0.0",
-    "hash": "sha256-mlDTa1dSIt73IcNrq66s4rCvb2AHZx+uDskAilraORM="
+    "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
   },
   {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "9.0.0",
-    "hash": "sha256-ZNLusK1CRuq5BZYZMDqaz04PIKScE2Z7sS2tehU7EJs="
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "11.0.1",
+    "hash": "sha256-5zBb2etiXydryfgelMZgtD5UvjRR3UtgAsvZFpvX/+c="
   },
   {
     "pname": "Microsoft.IO.RecyclableMemoryStream",
     "version": "3.0.1",
     "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
   },
+  {
+    "pname": "Microsoft.NET.StringTools",
+    "version": "18.9.6",
+    "hash": "sha256-R/dIYS0jMyMLJDNnhvbKz3KnmFaNmsDiEw/MIUlTef4="
+  },
   {
     "pname": "Microsoft.VisualStudio.SolutionPersistence",
     "version": "1.0.52",
@@ -589,11 +429,6 @@
     "version": "2.2.1",
     "hash": "sha256-eUZF2/0w5IgGY9UtnZIk1VwwH6VCKP9iPJXVcseIc0c="
   },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
-  },
   {
     "pname": "Newtonsoft.Json",
     "version": "13.0.4",
@@ -601,18 +436,18 @@
   },
   {
     "pname": "Npgsql",
-    "version": "10.0.3",
-    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+    "version": "11.0.0",
+    "hash": "sha256-Ds+iWnJgUWj89GcxiI2mSvd2pMklmr22tM80zuX8TzQ="
   },
   {
     "pname": "Npgsql.EntityFrameworkCore.PostgreSQL",
-    "version": "10.0.3",
-    "hash": "sha256-2ImviEfJ21Dk7pjLJRFCndi5fqDLOl4gkmtGxH3O48Q="
+    "version": "11.0.0",
+    "hash": "sha256-T58TRdJUzMljhSfSaolADduVWzGeLLLwmFML2XHPPBc="
   },
   {
     "pname": "NuGet.Versioning",
-    "version": "8.0.0",
-    "hash": "sha256-UzA6qEqQ4qfNMypiAHM8EnSL5bXX1qiz08lIDfD7ZWU="
+    "version": "8.0.1",
+    "hash": "sha256-YrB2qjY+FAhVew946Hwkqxbp7OadmG/ItmFH2s/Lr3g="
   },
   {
     "pname": "Octokit",
@@ -694,11 +529,6 @@
     "version": "2.8.0",
     "hash": "sha256-MBL9AWGV8UthhiHXnqH3EsfIyXnxdLWqAdFa6QvQ2To="
   },
-  {
-    "pname": "Serilog",
-    "version": "4.3.0",
-    "hash": "sha256-jyIy4BjsyFXge3aO4GRFAdnX4/rz1MHfBkBDIpCDsTw="
-  },
   {
     "pname": "Serilog",
     "version": "4.4.2",
@@ -711,8 +541,8 @@
   },
   {
     "pname": "Serilog.Settings.Configuration",
-    "version": "10.0.1",
-    "hash": "sha256-aR+zh+LH9gshorDgm3YDq/KaRNNTZMqCfvXAgQ9EYmQ="
+    "version": "11.0.1",
+    "hash": "sha256-4ua6f3KpKfnUhEFN827u6UDg7UpxgRnwvAMVWdHdxss="
   },
   {
     "pname": "Serilog.Sinks.Console",
@@ -774,25 +604,30 @@
     "version": "22.0.1",
     "hash": "sha256-e7+v1rSQVYfp6Ri+8pBT4Z1AcQTemtgwfgOn4hwOdE0="
   },
+  {
+    "pname": "SQLite",
+    "version": "3.53.4",
+    "hash": "sha256-VkHrWOiEKf1z0J/ClL2qYQpumQmfQUHekSpeSqbXc8o="
+  },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.13",
-    "hash": "sha256-iaIW+AWdCcq8tFq3WsLxgLczMjwn1Bz5qYHcX1tcbA8="
+    "version": "3.0.5",
+    "hash": "sha256-4yXOYahryjgfvTVIcmRIHhxqOWY1Rv7IIDX6ZhGYwqE="
   },
   {
-    "pname": "SQLitePCLRaw.core",
-    "version": "2.1.13",
-    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
+    "pname": "SQLitePCLRaw.config.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-HDkIERpKFOiYg5g2vqnE2jkO3GabKXxATekkIqvuOrE="
   },
   {
-    "pname": "SQLitePCLRaw.lib.e_sqlite3",
-    "version": "2.1.13",
-    "hash": "sha256-0H0TtHeRI8+lazNItQTVeiq2/BDHZPtuLJ14eYfjkgE="
+    "pname": "SQLitePCLRaw.core",
+    "version": "3.0.5",
+    "hash": "sha256-dHa0uOBn2IxMtZijGJO1EQN7iOBcKNUk9LRDP+n2kEg="
   },
   {
     "pname": "SQLitePCLRaw.provider.e_sqlite3",
-    "version": "2.1.13",
-    "hash": "sha256-UT7yul0BwU0egDLZ0sosiYXffsfTUfDkCRdHYRSsH5w="
+    "version": "3.0.5",
+    "hash": "sha256-EMbT2qxDK7OC3aBsNeX3/8zjYYeSFBvZFlZSfwbvWyU="
   },
   {
     "pname": "System.CodeDom",
@@ -801,43 +636,38 @@
   },
   {
     "pname": "System.Composition",
-    "version": "9.0.0",
-    "hash": "sha256-FehOkQ2u1p8mQ0/wn3cZ+24HjhTLdck8VZYWA1CcgbM="
+    "version": "10.0.1",
+    "hash": "sha256-t6hzhdjJl8XBIAry9auOZEy8jkKy1qDRmrZxO+IsmXQ="
   },
   {
     "pname": "System.Composition.AttributedModel",
-    "version": "9.0.0",
-    "hash": "sha256-a7y7H6zj+kmYkllNHA402DoVfY9IaqC3Ooys8Vzl24M="
+    "version": "10.0.1",
+    "hash": "sha256-7jwCCz7Ajmpj26JPlMxU7YbwgxuIHuPvhhwWF2Nyhdw="
   },
   {
     "pname": "System.Composition.Convention",
-    "version": "9.0.0",
-    "hash": "sha256-tw4vE5JRQ60ubTZBbxoMPhtjOQCC3XoDFUH7NHO7o8U="
+    "version": "10.0.1",
+    "hash": "sha256-eWrZ0FvOnhhayxT193qjUy2f0cwhf01jJazpgfVb3Fk="
   },
   {
     "pname": "System.Composition.Hosting",
-    "version": "9.0.0",
-    "hash": "sha256-oOxU+DPEEfMCuNLgW6wSkZp0JY5gYt44FJNnWt+967s="
+    "version": "10.0.1",
+    "hash": "sha256-plHdjDS7vCYaP7Uasnx1J9arP9dzDFUl9EPelYj0f0Q="
   },
   {
     "pname": "System.Composition.Runtime",
-    "version": "9.0.0",
-    "hash": "sha256-AyIe+di1TqwUBbSJ/sJ8Q8tzsnTN+VBdJw4K8xZz43s="
+    "version": "10.0.1",
+    "hash": "sha256-mOQdwuSR9Akrbvgq0Ujr+uDN+vFjNbOi1ucOUspvEhU="
   },
   {
     "pname": "System.Composition.TypedParts",
-    "version": "9.0.0",
-    "hash": "sha256-F5fpTUs3Rr7yP/NyIzr+Xn5NdTXXp8rrjBnF9UBBUog="
+    "version": "10.0.1",
+    "hash": "sha256-5jBc/52m2MQxR5+AkauTEGhza4sNXr9An1IPQNkvffA="
   },
   {
     "pname": "System.Configuration.ConfigurationManager",
-    "version": "10.0.0",
-    "hash": "sha256-wiKDcpzYRM2Qsb9EE5luJYpjeItQXJT8LvdruqeqZtg="
-  },
-  {
-    "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.0",
-    "hash": "sha256-pN3tld926Fp0n5ZNjjzIJviUQrynlOAB0vhc1aoso6E="
+    "version": "11.0.1",
+    "hash": "sha256-CQMy4NPWawh+arxyidKaTENsrUmE9Bx5tFOhndWrIfg="
   },
   {
     "pname": "System.Diagnostics.EventLog",
@@ -849,21 +679,6 @@
     "version": "8.0.1",
     "hash": "sha256-xf0BAfqQvITompBsvfpxiLts/6sRQEzdjNA3f/q/vY4="
   },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "11.0.0",
-    "hash": "sha256-RDfyf6WjPb7p48eWMEabui+Wy54gDa5nBljDD4/NqUE="
-  },
-  {
-    "pname": "System.Reflection.TypeExtensions",
-    "version": "4.7.0",
-    "hash": "sha256-GEtCGXwtOnkYejSV+Tfl+DqyGq5jTUaVyL9eMupMHBM="
-  },
-  {
-    "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.0",
-    "hash": "sha256-hoR1lVXVEUXfItNzJ23/SRybLBqaf4ZYzJBjlWgHpSM="
-  },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "11.0.1",
@@ -879,16 +694,6 @@
     "version": "11.0.1",
     "hash": "sha256-dI6gWjJLzgFeLiXonYezSGXGQewDAoCitnxT3YS+YBo="
   },
-  {
-    "pname": "System.Text.Encodings.Web",
-    "version": "11.0.0",
-    "hash": "sha256-FYVZBByV2Yb2jgmuYXkdxWFeFEU/uTgKBu1jjnmH4VE="
-  },
-  {
-    "pname": "System.Text.Json",
-    "version": "11.0.0",
-    "hash": "sha256-A/XJFdUNDZYBNUw+Up5AllWBhmB1u73fdWtBZIQqCA0="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
     "version": "0.94.1",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 808aee47d3ef..66e7eba2d30a 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -16,7 +16,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "libation";
-  version = "14.3.7";
+  version = "14.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,22 +25,18 @@ buildDotnetModule (finalAttrs: {
     owner = "LibationOrg";
     repo = "Libation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lO7TkX9c2Qj7f324PmZ70VI/dcKeuznMUJldEsGbj3I=";
+    hash = "sha256-EPrdUJNco8Wk8sHA7Zl01o0LYLrm3jCIbeovXIwMZI0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/Source";
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
 
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
 
   nugetDeps = ./deps.json;
 
-  dotnetFlags = [
-    "-p:PublishReadyToRun=false"
-    # for some reason this is set to win-x64 in the project files
-    "-p:RuntimeIdentifier="
-  ];
+  dotnetFlags = [ "-p:PublishReadyToRun=false" ];
 
   projectFile = [
     "LibationAvalonia/LibationAvalonia.csproj"
