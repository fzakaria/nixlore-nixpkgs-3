From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin reproducible builds
Date: Mon, 18 Jun 2018 23:14:43 +0000
Message-ID: <21629.c398224221@nixpkgs.nixlore.dev>
In-Reply-To: <21629@nixpkgs.nixlore.dev>
References: <21629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21629#issuecomment-398224221
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this was always the case, but hello looks reproducible now. However only when built on the same machine/os version.

I wonder where 10.12/10.13 is leaked from, it's possible that is the cause of the offset differences.

```diff
 Load command 0
       cmd LC_SEGMENT_64
   cmdsize 72
@@ -108,10 +108,10 @@
    nsects 7
     flags 0x0
 Section
-  sectname __got
+  sectname __nl_symbol_ptr
    segname __DATA
       addr 0x0000000100005000
-      size 0x0000000000000028
+      size 0x0000000000000010
     offset 20480
      align 2^3 (8)
     reloff 0
@@ -120,16 +120,16 @@
  reserved1 41 (index into indirect symbol table)
  reserved2 0
 Section
-  sectname __nl_symbol_ptr
+  sectname __got
    segname __DATA
-      addr 0x0000000100005028
-      size 0x0000000000000010
-    offset 20520
+      addr 0x0000000100005010
+      size 0x0000000000000028
+    offset 20496
      align 2^3 (8)
     reloff 0
     nreloc 0
      flags 0x00000006
- reserved1 46 (index into indirect symbol table)
+ reserved1 43 (index into indirect symbol table)
  reserved2 0
 Section
   sectname __la_symbol_ptr
@@ -196,9 +196,9 @@
   cmdsize 72
   segname __LINKEDIT
    vmaddr 0x0000000100006000
-   vmsize 0x00000000000018fc
+   vmsize 0x0000000000001904
   fileoff 24576
- filesize 6396
+ filesize 6404
   maxprot 0x00000007
  initprot 0x00000001
    nsects 0
@@ -209,19 +209,19 @@
      rebase_off 0
     rebase_size 0
        bind_off 24576
-      bind_size 112
+      bind_size 120
   weak_bind_off 0
  weak_bind_size 0
-  lazy_bind_off 24688
+  lazy_bind_off 24696
  lazy_bind_size 648
-     export_off 25336
+     export_off 25344
     export_size 1224
 Load command 5
      cmd LC_SYMTAB
  cmdsize 24
-  symoff 26672
+  symoff 26680
    nsyms 132
-  stroff 29140
+  stroff 29148
  strsize 1832
 Load command 6
             cmd LC_DYSYMTAB
@@ -238,7 +238,7 @@
         nmodtab 0
    extrefsymoff 0
     nextrefsyms 0
- indirectsymoff 28784
+ indirectsymoff 28792
   nindirectsyms 89
       extreloff 0
         nextrel 0
@@ -251,12 +251,12 @@
 Load command 8
      cmd LC_UUID
  cmdsize 24
-    uuid E0DB2092-9D68-378E-919B-11F4FBC178C8
+    uuid 4490662C-1618-3452-91F7-B931CA6CE292
 Load command 9
       cmd LC_VERSION_MIN_MACOSX
   cmdsize 16
   version 10.10
-      sdk 10.12
+      sdk 10.13
 Load command 10
       cmd LC_SOURCE_VERSION
   cmdsize 16
@@ -280,10 +280,10 @@
 Load command 14
       cmd LC_FUNCTION_STARTS
   cmdsize 16
-  dataoff 26560
+  dataoff 26568
  datasize 96
 Load command 15
       cmd LC_DATA_IN_CODE
   cmdsize 16
-  dataoff 26656
+  dataoff 26664
  datasize 16
```
