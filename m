From: "Jonathan Cao" <caojiasen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ultradefrag: init at 5.0.0AB.8
Date: Thu, 24 Dec 2026 00:37:23 +0000
Message-ID: <606718.patch.d817b39f39e0@nixpkgs.nixlore.dev>
In-Reply-To: <606718@nixpkgs.nixlore.dev>
References: <606718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606718/commits/d817b39f39e0d69ddfdc0fbd17662efaea886a34
X-GitHub-Login: caoculus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultradefrag/fix-build.patch   | 165 ++++++++++++++++++
 .../fix-format-message-return-value.patch     |  21 +++
 pkgs/by-name/ul/ultradefrag/package.nix       |  71 ++++++++
 3 files changed, 257 insertions(+)
 create mode 100644 pkgs/by-name/ul/ultradefrag/fix-build.patch
 create mode 100644 pkgs/by-name/ul/ultradefrag/fix-format-message-return-value.patch
 create mode 100644 pkgs/by-name/ul/ultradefrag/package.nix

diff --git a/pkgs/by-name/ul/ultradefrag/fix-build.patch b/pkgs/by-name/ul/ultradefrag/fix-build.patch
new file mode 100644
index 000000000000..5f33345e20ca
--- /dev/null
+++ b/pkgs/by-name/ul/ultradefrag/fix-build.patch
@@ -0,0 +1,165 @@
+diff --git a/console/defrag.c b/console/defrag.c
+index 963613b..7cbee6b 100644
+--- a/console/defrag.c
++++ b/console/defrag.c
+@@ -30,6 +30,7 @@
+ #ifdef LINUX
+ #include <fcntl.h>
+ #include <errno.h>
++#include <unistd.h>
+ #endif
+ #include "extrawin.h"
+ 
+@@ -730,7 +731,7 @@ static int process_volumes(void)
+ #if STSC
+             f = open(path->path,O_RDONLY);
+ #else
+-            f = open64(path->path,O_RDONLY);
++            f = open(path->path,O_RDONLY);
+ #endif
+             if (f > 0) {
+                 n = read(f,buf,512);
+diff --git a/dll/udefrag/udefrag-internals.h b/dll/udefrag/udefrag-internals.h
+index dd4161b..1629d6b 100644
+--- a/dll/udefrag/udefrag-internals.h
++++ b/dll/udefrag/udefrag-internals.h
+@@ -235,6 +235,10 @@ typedef struct _udefrag_job_parameters {
+     progress_feedback_callback feedback;        /* option feedback to user */
+ } udefrag_job_parameters;
+ 
++#ifdef LINUXMODE
++void deliver_progress_info(udefrag_job_parameters *jp,int completion_status);
++#endif
++
+ int  get_options(udefrag_job_parameters *jp);
+ void release_options(udefrag_job_parameters *jp);
+ int save_fragmentation_reports(udefrag_job_parameters *jp);
+diff --git a/include/linux.h b/include/linux.h
+index 1648ce3..6a4430e 100644
+--- a/include/linux.h
++++ b/include/linux.h
+@@ -258,11 +258,15 @@ DWORD WINAPI GetEnvironmentVariableW(const utf_t*, utf_t*, DWORD);
+ BOOLEAN WINAPI SetEnvironmentVariableA(const char*, const char*);
+ BOOLEAN WINAPI SetEnvironmentVariableW(const utf_t*, const utf_t*);
+ DWORD WINAPI GetLastError(void);
++DWORD WINAPI FormatMessage(DWORD, LPCVOID, DWORD, DWORD, LPSTR, DWORD, va_list*);
++DWORD WINAPI FormatMessageA(DWORD, LPCVOID, DWORD, DWORD, LPSTR, DWORD, va_list*);
+ VOID WINAPI RtlZeroMemory(VOID*, SIZE_T); /* not WINAPI according to msdn */
++LPVOID LocalFree(LPVOID);
+ BOOLEAN WINAPI SetConsoleCursorPosition(HANDLE, COORD);
+ BOOLEAN WINAPI SetConsoleTextAttribute(HANDLE, WORD);
+ BOOLEAN WINAPI GetConsoleScreenBufferInfo(HANDLE, CONSOLE_SCREEN_BUFFER_INFO*);
+ BOOLEAN WINAPI SetConsoleWindowInfo(HANDLE, BOOLEAN, const SMALL_RECT*);
++BOOLEAN WINAPI SetConsoleCtrlHandler(PHANDLER_ROUTINE, BOOLEAN);
+ DWORD MAKELANGID(DWORD, DWORD);
+ /*
+  *             Extended C library for processing utf16le strings
+@@ -285,8 +289,10 @@ const char *printableutf16(const utf16_t*);
+ utf_t utflower(utf_t);
+ char *_strupr(char*);
+ char *_strlwr(char*);
++utf_t *_wcsupr(utf_t*);
+ 
+ int _vsnprintf(char*, size_t sz, const char*, va_list);
++int _snprintf(char*, int, const char*, ...);
+ int _snwprintf(utf_t*, size_t, const utf_t*, ...);
+ #if WNSC | STSC | SPGC
+ int safe_fprintf(struct _iobuf*, const char*, ...);
+@@ -296,6 +302,12 @@ int safe_fprintf(struct _IO_FILE*, const char*, ...);
+ void safe_dump(struct _IO_FILE*, const char*, const char*, int);
+ #endif
+ const char *calledfrom(void*);
++void WgxDbgPrintLastError(const char*, ...);
++void display_error(char*);
++int ntfs_mounted_device(const char*);
++int _getch(void);
++int winx_bytes_to_hr(ULONGLONG, int, char*, int);
++void winx_unload_library(void);
+ 
+ /*
+  *		Miscellaneous
+@@ -308,6 +320,7 @@ const char *calledfrom(void*);
+ void stop_there(int, const char*, int);
+ #define get_out(n) stop_there(n,__FILE__,__LINE__)
+ void initwincalls(void);
++void endwincalls(void);
+ 
+ /*
+  *           Memory allocation through libntfs-3g
+diff --git a/wincalls/curses.c b/wincalls/curses.c
+index 8b15d4f..3345f8d 100644
+--- a/wincalls/curses.c
++++ b/wincalls/curses.c
+@@ -36,6 +36,7 @@
+ 
+ #define trace stdtrace /* symbol conflict with curses */
+ #include <curses.h>
++#include <term.h>
+ #undef trace
+ 
+ #ifndef UNTHREADED
+diff --git a/wincalls/ntfs-3g.c b/wincalls/ntfs-3g.c
+index c2031a3..b73e35b 100644
+--- a/wincalls/ntfs-3g.c
++++ b/wincalls/ntfs-3g.c
+@@ -35,6 +35,7 @@
+ #include <string.h>
+ #include <stdlib.h>
+ #include <stdarg.h>
++#include <time.h>
+ #include <sys/stat.h>
+ #include <errno.h>
+ 
+diff --git a/wincalls/wincalls.c b/wincalls/wincalls.c
+index f92bbfb..3c602b4 100644
+--- a/wincalls/wincalls.c
++++ b/wincalls/wincalls.c
+@@ -39,6 +39,7 @@
+ #include <getopt.h>
+ //#include <malloc.h>
+ #include <time.h>
++#include <unistd.h>
+ #include <sys/time.h>
+ #include <signal.h>
+ #include <errno.h>
+@@ -50,6 +51,11 @@
+ #include "ntfs-3g.h"
+ #include "extrawin.h"
+ 
++#ifdef CURSES
++int curs_set(int);
++int endwin(void);
++#endif
++
+ #if STSC
+ #undef USETIMEOFDAY
+ #else
+@@ -1197,7 +1203,11 @@ fprintf(stderr,"** Heap was not allocated\n");
+ NTSTATUS NTAPI NtAllocateVirtualMemory(HANDLE a, PVOID *b, SIZE_T c, SIZE_T *d, SIZE_T e, SIZE_T f)
+ RUNDEF(NtAllocateVirtualMemory)
+ 
+-UNDEF(LocalFree)
++LPVOID LocalFree(LPVOID p)
++{
++	free(p);
++	return (NULL);
++}
+ 
+ NTSTATUS NTAPI NtFreeVirtualMemory(HANDLE a, PVOID *b, SIZE_T *c, SIZE_T d)
+ RUNDEF(NtFreeVirtualMemory)
+@@ -2136,7 +2146,14 @@ RUNDEF(SetConsoleWindowInfo)
+ UNDEF(udefrag_fbsize)
+ UNDEF(udefrag_toupper)
+ 
+-UNDEF(_wcsupr)
++utf_t *_wcsupr(utf_t *s)
++{
++	utf_t *p;
++
++	for (p = s; p && *p; p++)
++		*p = winx_toupper(*p);
++	return (s);
++}
+ 
+ utf16_t * WINAPI GetCommandLineW(void)
+    {
diff --git a/pkgs/by-name/ul/ultradefrag/fix-format-message-return-value.patch b/pkgs/by-name/ul/ultradefrag/fix-format-message-return-value.patch
new file mode 100644
index 000000000000..2e054827962a
--- /dev/null
+++ b/pkgs/by-name/ul/ultradefrag/fix-format-message-return-value.patch
@@ -0,0 +1,21 @@
+diff --git a/wincalls/wincalls.c b/wincalls/wincalls.c
+index 3c602b4..9d507e6 100644
+--- a/wincalls/wincalls.c
++++ b/wincalls/wincalls.c
+@@ -2315,14 +2315,14 @@ DWORD WINAPI FormatMessageA(DWORD flg, LPCVOID src, DWORD idmess,
+                  DWORD idlang, LPSTR buf, DWORD sz, va_list *args)
+ //DWORD WINAPI FormatMessageA(long, char*, long, long, char*, long, va_list*)
+ {
+-	return (-1);  /* return an error */
++	return 0;  /* return an error */
+ }
+ 
+ DWORD WINAPI FormatMessage(DWORD flg, LPCVOID src, DWORD idmess,
+                  DWORD idlang, LPSTR buf, DWORD sz, va_list *args)
+ //DWORD WINAPI FormatMessage(long, char*, long, long, char*, long, va_list*)
+ {
+-	return (-1);  /* return an error */
++	return 0;  /* return an error */
+ }
+ 
+ NTSTATUS NTAPI xNtCreateFile(PHANDLE ph, ACCESS_MASK acc, POBJECT_ATTRIBUTES p,
diff --git a/pkgs/by-name/ul/ultradefrag/package.nix b/pkgs/by-name/ul/ultradefrag/package.nix
new file mode 100644
index 000000000000..f7ab66de9b20
--- /dev/null
+++ b/pkgs/by-name/ul/ultradefrag/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  ntfs3g,
+  dos2unix,
+  installShellFiles,
+  ncurses,
+}:
+
+let
+  glibc = stdenv.cc.libc;
+  gccUnwrapped = stdenv.cc.cc;
+  gccDir = "${gccUnwrapped}/lib/gcc/${stdenv.hostPlatform.config}/${lib.getVersion gccUnwrapped}";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ultradefrag";
+  version = "5.0.0AB.8";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "http://web.archive.org/web/20220418235325/http://jp-andre.pagesperso-orange.fr/${finalAttrs.pname}-${finalAttrs.version}.zip";
+    hash = "sha256-ybVA1KVP+SdIKdH+RtoOuTmWyvmJBejPvsXr5yPGXSM=";
+  };
+  sourceRoot = "source/src";
+
+  nativeBuildInputs = [
+    dos2unix
+    installShellFiles
+  ];
+  buildInputs = [
+    ncurses
+    ntfs3g
+  ];
+
+  prePatch = ''
+    dos2unix \
+    wincalls/wincalls.c \
+    console/defrag.c
+  '';
+  patches = [
+    ./fix-build.patch
+    ./fix-format-message-return-value.patch
+  ];
+
+  makeFlags = [
+    "LIB1=${glibc}/lib"
+    "LIB2=${gccDir}"
+    "NTFS=${lib.getDev ntfs3g}/include/ntfs-3g"
+    "NTFSLIB=${lib.getLib ntfs3g}/lib/libntfs-3g.so"
+  ];
+
+  installPhase = ''
+    installBin udefrag
+    for f in man/*.man; do
+      installManPage --name "$(basename "$f" .man).1" "$f"
+    done
+  '';
+
+  meta = {
+    description = "Powerful disk defragmentation tool for NTFS file systems";
+    mainProgram = "udefrag";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      caoculus
+    ];
+  };
+})
