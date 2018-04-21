From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] enhanced-ctorrent: use fetchpatch instead
Date: Sat, 21 Apr 2018 19:28:21 +0000
Message-ID: <39311.patch.53bfe814a795@nixpkgs.nixlore.dev>
In-Reply-To: <39311@nixpkgs.nixlore.dev>
References: <39311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39311/commits/53bfe814a795f4c83be8773cde93dd04f93a53e0
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../enhanced-ctorrent/FTBFS-fix.diff          |  15 --
 .../enhanced-ctorrent/cve-security-fix.diff   | 215 ------------------
 .../networking/enhanced-ctorrent/default.nix  |  13 +-
 3 files changed, 11 insertions(+), 232 deletions(-)
 delete mode 100644 pkgs/applications/networking/enhanced-ctorrent/FTBFS-fix.diff
 delete mode 100644 pkgs/applications/networking/enhanced-ctorrent/cve-security-fix.diff

diff --git a/pkgs/applications/networking/enhanced-ctorrent/FTBFS-fix.diff b/pkgs/applications/networking/enhanced-ctorrent/FTBFS-fix.diff
deleted file mode 100644
index 26829caf3d2d..000000000000
--- a/pkgs/applications/networking/enhanced-ctorrent/FTBFS-fix.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-Description: added a false instruction into line 360 preventing a FTBFS after applying cve-security-fix patch. (which contains NMU changes)
-Author: Andrea Veri <and@debian.org>
-
-diff -urNad ctorrent-1.3.4+dnh3.3.2~/btcontent.cpp ctorrent-1.3.4+dnh3.3.2/btcontent.cpp
---- ctorrent-1.3.4+dnh3.3.2~/btcontent.cpp	2008-06-15 02:00:19.000000000 +0200
-+++ ctorrent-1.3.4+dnh3.3.2/btcontent.cpp	2009-07-13 00:15:14.000000000 +0200
-@@ -357,7 +357,7 @@
- 
-   cfg_req_queue_length = (m_piece_length / cfg_req_slice_size) * 2 - 1;
- 
--  if( m_btfiles.BuildFromMI(b, flen, saveas) < 0 ) ERR_RETURN();
-+  if( m_btfiles.BuildFromMI(b, flen, saveas, 0) < 0 ) ERR_RETURN();
- 
-   delete []b;
-   b = (char *)0;
diff --git a/pkgs/applications/networking/enhanced-ctorrent/cve-security-fix.diff b/pkgs/applications/networking/enhanced-ctorrent/cve-security-fix.diff
deleted file mode 100644
index 109ad1aab513..000000000000
--- a/pkgs/applications/networking/enhanced-ctorrent/cve-security-fix.diff
+++ /dev/null
@@ -1,215 +0,0 @@
-Description: Patch made to re-apply NMU changes regarding a security fix, take a look at bug #530255 on Debian BTS.
-Author: Andrea Veri <and@debian.org>
-
-diff -urNad ctorrent-1.3.4+dnh3.3.2~/bencode.cpp ctorrent-1.3.4+dnh3.3.2/bencode.cpp
---- ctorrent-1.3.4+dnh3.3.2~/bencode.cpp	2008-06-15 02:00:19.000000000 +0200
-+++ ctorrent-1.3.4+dnh3.3.2/bencode.cpp	2009-07-12 23:53:50.000000000 +0200
-@@ -233,22 +233,28 @@
-   return bencode_end_dict_list(fp);
- }
- 
--size_t decode_list2path(const char *b, size_t n, char *pathname)
-+size_t decode_list2path(const char *b, size_t n, char *pathname, size_t maxlen)
- {
-   const char *pb = b;
--  const char *s = (char *) 0;
--  size_t r,q;
-+  const char *s = (char *)0;
-+  const char *endmax = pathname + maxlen - 1;
-+  size_t r, q;
- 
-   if( 'l' != *pb ) return 0;
-   pb++;
-   n--;
-   if( !n ) return 0;
--  for(; n;){
--    if(!(r = buf_str(pb, n, &s, &q)) ) return 0;
-+  while( n && pathname < endmax ){
-+   if( !(r = buf_str(pb, n, &s, &q)) ) return 0;
-+   if( q >= maxlen ) return 0;
-     memcpy(pathname, s, q);
-     pathname += q;
--    pb += r; n -= r; 
--    if( 'e' != *pb ){*pathname = PATH_SP, pathname++;} else break;
-+    maxlen -= q;
-+    pb += r;
-+    n -= r;
-+    if( 'e' == *pb ) break;
-+    if( pathname >= endmax ) return 0;
-+    *pathname++ = PATH_SP;
-   }
-   *pathname = '\0';
-   return (pb - b + 1);
-diff -urNad ctorrent-1.3.4+dnh3.3.2~/bencode.h ctorrent-1.3.4+dnh3.3.2/bencode.h
---- ctorrent-1.3.4+dnh3.3.2~/bencode.h	2008-06-15 02:00:19.000000000 +0200
-+++ ctorrent-1.3.4+dnh3.3.2/bencode.h	2009-07-13 00:04:29.000000000 +0200
-@@ -25,7 +25,7 @@
- size_t decode_list(const char *b,size_t len,const char *keylist);
- size_t decode_rev(const char *b,size_t len,const char *keylist);
- size_t decode_query(const char *b,size_t len,const char *keylist,const char **ps,size_t *pi,int64_t *pl,int method);
--size_t decode_list2path(const char *b, size_t n, char *pathname);
-+size_t decode_list2path(const char *b, size_t n, char *pathname, size_t maxlen);
- size_t bencode_buf(const char *str,size_t len,FILE *fp);
- size_t bencode_str(const char *str, FILE *fp);
- size_t bencode_int(const uint64_t integer, FILE *fp);
-diff -urNad ctorrent-1.3.4+dnh3.3.2~/btfiles.cpp ctorrent-1.3.4+dnh3.3.2/btfiles.cpp
---- ctorrent-1.3.4+dnh3.3.2~/btfiles.cpp	2008-06-15 02:00:19.000000000 +0200
-+++ ctorrent-1.3.4+dnh3.3.2/btfiles.cpp	2009-07-13 00:02:32.000000000 +0200
-@@ -353,6 +353,7 @@
-     }else{
-       CONSOLE.Warning(1, "error, \"%s\" is not a directory or regular file.",
-         fn);
-+      errno = EINVAL;
-       closedir(dp);
-       return -1;
-     }
-@@ -444,12 +445,13 @@
-   }else{
-     CONSOLE.Warning(1, "error, \"%s\" is not a directory or regular file.",
-       pathname);
-+    errno = EINVAL;
-     return -1;
-   }
-   return 0;
- }
- 
--int btFiles::BuildFromMI(const char *metabuf, const size_t metabuf_len, const char *saveas)
-+int btFiles::BuildFromMI(const char *metabuf, const size_t metabuf_len, const char *saveas, bool exam_only)
- {
-   char path[MAXPATHLEN];
-   const char *s, *p;
-@@ -464,6 +466,13 @@
-   memcpy(path, s, q);
-   path[q] = '\0';
- 
-+  if( !exam_only &&
-+      (PATH_SP == path[0] || '/' == path[0] || 0==strncmp("..", path, 2)) ){
-+    CONSOLE.Warning(1, "error, unsafe path \"%s\" in torrent data", path);
-+    errno = EINVAL;
-+    return -1;
-+  }
-+
-   r = decode_query(metabuf, metabuf_len, "info|files", (const char**)0, &q,
-                    (int64_t*)0, QUERY_POS);
- 
-@@ -529,7 +538,20 @@
-       r = decode_query(p, dl, "path", (const char **)0, &n, (int64_t*)0,
-                        QUERY_POS);
-       if( !r ) return -1;
--      if(!decode_list2path(p + r, n, path)) return -1;
-+      if(!decode_list2path(p + r, n, path, sizeof(path))){
-+        CONSOLE.Warning(1, "error, invalid path in torrent data for file %lu",
-+          (unsigned long)m_nfiles);
-+        delete pbf;
-+        errno = EINVAL;
-+        return -1;
-+      }
-+      if( !exam_only && (PATH_SP == path[0] || '/' == path[0] || 0==strncmp("..", path, 2)) ){
-+        CONSOLE.Warning(1, "error, unsafe path \"%s\" in torrent data for file %lu",
-+          path, (unsigned long)m_nfiles);
-+        delete pbf; 
-+        errno = EINVAL;
-+        return -1;
-+      }
- 
-       int f_conv;
-       char *tmpfn = new char[strlen(path)*2+5];
-@@ -632,22 +654,26 @@
-         if( !_btf_creat_by_path(fn,pbt->bf_length)){
-           CONSOLE.Warning(1, "error, create file \"%s\" failed:  %s", fn,
-             strerror(errno));
-+          errno = EINVAL;
-           return -1;
-         }
-       }else{
-         CONSOLE.Warning(1, "error, couldn't create file \"%s\":  %s", fn,
-           strerror(errno));
-+        errno = EINVAL;
-         return -1;
-       }
-     }else{
-       if( !check_exist) check_exist = 1;
-       if( !(S_IFREG & sb.st_mode) ){
-         CONSOLE.Warning(1, "error, file \"%s\" is not a regular file.", fn);
-+        errno = EINVAL;
-         return -1;
-       }
-       if(sb.st_size != pbt->bf_length){
-         CONSOLE.Warning(1,"error, file \"%s\" size doesn't match; must be %llu",
-                 fn, (unsigned long long)(pbt->bf_length));
-+        errno = EINVAL;
-         return -1;
-       }
-     }
-@@ -656,6 +682,7 @@
-   m_file = new BTFILE *[m_nfiles];
-   if( !m_file ){
-     CONSOLE.Warning(1, "error, failed to allocate memory for files list");
-+    errno = ENOMEM;
-     return -1;
-   }
-   for( pbt = m_btfhead; pbt; pbt = pbt->bf_next ){
-@@ -694,6 +721,31 @@
- size_t btFiles::FillMetaInfo(FILE* fp)
- {
-   BTFILE *p;
-+  const char *refname, *s;
-+  char path[MAXPATHLEN];
-+
-+  refname = m_directory ? m_directory : m_btfhead->bf_filename;
-+  while( (s = strchr(refname, PATH_SP)) && *(s + 1) ){
-+    refname = s + 1;
-+  }
-+  if( m_directory && '.' == *refname ){
-+    char dir[MAXPATHLEN];
-+    if( getcwd(dir, sizeof(dir)) && 0==chdir(m_directory) ){
-+      if( getcwd(path, sizeof(path)) ){
-+        refname = path;
-+        while( (s = strchr(refname, PATH_SP)) && *(s + 1) ){
-+          refname = s + 1;
-+        }
-+      }
-+      chdir(dir);
-+    }
-+  }
-+  if( '/' == *refname || '\0' == *refname || '.' == *refname ){
-+    CONSOLE.Warning(1, "error, inappropriate file or directory name \"%s\"",
-+      m_directory ? m_directory : m_btfhead->bf_filename);
-+    errno = EINVAL;
-+    return 0;
-+  }
-   if( m_directory ){
-     // multi files
-     if( bencode_str("files", fp) != 1 ) return 0;
-@@ -715,16 +767,16 @@
-     if(bencode_end_dict_list(fp) != 1 ) return 0;
-     
-     if(bencode_str("name", fp) != 1) return 0;
--    return bencode_str(m_directory, fp);
-+    return bencode_str(refname, fp);
-     
-   }else{
-     if( bencode_str("length", fp) != 1 ) return 0;
-     if( bencode_int(m_btfhead->bf_length, fp) != 1) return 0;
-     
-     if( bencode_str("name", fp) != 1 ) return 0;
--    return bencode_str(m_btfhead->bf_filename, fp);
-+    return bencode_str(refname, fp);
-   }
--  return 1;
-+  return 0;
- }
- 
- 
-diff -urNad ctorrent-1.3.4+dnh3.3.2~/btfiles.h ctorrent-1.3.4+dnh3.3.2/btfiles.h
---- ctorrent-1.3.4+dnh3.3.2~/btfiles.h	2008-06-15 02:00:19.000000000 +0200
-+++ ctorrent-1.3.4+dnh3.3.2/btfiles.h	2009-07-13 00:04:55.000000000 +0200
-@@ -61,7 +61,7 @@
-   
-   int BuildFromFS(const char *pathname);
-   int BuildFromMI(const char *metabuf, const size_t metabuf_len,
--                  const char *saveas);
-+                  const char *saveas, bool exam_only);
- 
-   char *GetDataName() const;
-   uint64_t GetTotalLength() const { return m_total_files_length; }
diff --git a/pkgs/applications/networking/enhanced-ctorrent/default.nix b/pkgs/applications/networking/enhanced-ctorrent/default.nix
index 754f80bacb33..2cfde73a01a6 100644
--- a/pkgs/applications/networking/enhanced-ctorrent/default.nix
+++ b/pkgs/applications/networking/enhanced-ctorrent/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   version = "dnh3.3.2";
@@ -10,7 +10,16 @@ stdenv.mkDerivation rec {
   };
 
   # These patches come from Debian and fix CVE-2009-1759.
-  patches = [ ./cve-security-fix.diff ./FTBFS-fix.diff ];
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/c/ctorrent/1.3.4.dnh3.3.2-5/debian/patches/cve-security-fix.diff";
+      sha256 = "1qkzzm8sfspbcs10azmmif4qcr7pr8r38dsa2py84lsjm1yi3kls";
+    })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/c/ctorrent/1.3.4.dnh3.3.2-5/debian/patches/FTBFS-fix.diff";
+      sha256 = "1m3zh96xwqjjzsbg62f7kx0miams58nys1f484qhdn870b5x9p06";
+    })
+  ];
 
   meta = {
     description = "BitTorrent client written in C++";
