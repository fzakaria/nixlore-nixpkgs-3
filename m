From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Sun, 24 Dec 2017 00:32:01 +0000
Message-ID: <23432.c353757022@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#issuecomment-353757022
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aflatter
I think, it would be good to provide some specific instructions how to reproduce the issue you had. Then we could test it if this lands.

@copumpkin
Regarding your main question. Initially I was thinking about doing something like that because many entries were quite regular. However there will be exceptions to patterns. For example
```
# ( diff -au system_kernel_symbols_x86_64 system_kernel_symbols_i386;
    diff -au system_c_symbols_x86_64 system_c_symbols_i386 ) \
    | egrep \\\$INODE64\$ -A 2
```
```
 _fstatfs$INODE64 <--------- exception
 _fstatfs64
 _fsync
--
-___opendir2$INODE64
+___opendir2$INODE64$UNIX2003
+___opendir2$UNIX2003
--
 __readdir_unlocked$INODE64 <--------- exception
 __reclaim_telldir
 __seekdir
-__seekdir$INODE64
+__seekdir$INODE64$UNIX2003
+__seekdir$UNIX2003
--
-_fdopendir$INODE64
+_fdopendir$INODE64$UNIX2003
+_fdopendir$UNIX2003
--
 _fts_set$INODE64 <--------- exception
 _ftw
-_ftw$INODE64
+_ftw$INODE64$UNIX2003
+_ftw$UNIX2003
--
<snip>
```
```
( diff -au system_kernel_symbols_x86_64 system_kernel_symbols_i386;
    diff -au system_c_symbols_x86_64 system_c_symbols_i386 ) \
    | egrep \\\$NOCANCEL\$ -A 2
```
```
<snip>
--
 _openat$NOCANCEL  <--------- exception
@@ -779,7 +821,8 @@
 _pid_suspend
--
-_poll$NOCANCEL
+_poll$NOCANCEL$UNIX2003
+_poll$UNIX2003
--
-_pread$NOCANCEL
+_pread$NOCANCEL$UNIX2003
+_pread$UNIX2003
--
 _pselect$DARWIN_EXTSN$NOCANCEL <--------- exception
-_pselect$NOCANCEL
+_pselect$NOCANCEL$UNIX2003
+_pselect$UNIX2003
--
-_pwrite$NOCANCEL
+_pwrite$NOCANCEL$UNIX2003
+_pwrite$UNIX2003
--
-_read$NOCANCEL
+_read$NOCANCEL$UNIX2003
+_read$UNIX2003
--
-_readv$NOCANCEL
+_readv$NOCANCEL$UNIX2003
+_readv$UNIX2003
--
-_recvfrom$NOCANCEL
+_recvfrom$NOCANCEL$UNIX2003
+_recvfrom$UNIX2003
--
-_recvmsg$NOCANCEL
+_recvmsg$NOCANCEL$UNIX2003
+_recvmsg$UNIX2003
--
 _select$DARWIN_EXTSN$NOCANCEL <--------- exception
-_select$NOCANCEL
+_select$NOCANCEL$UNIX2003
+_select$UNIX2003
--
<snip>
```
You can see quite a few exceptions. And there are some additional differences that don't fall into the regular patterns.

Storing a raw diff would be quite big and probably slightly unpleasant to maintain. Instead of working with diffs I'd personally prefer the usual ```git add -p```, ```git reset -p```. If we consider the "recent" activity related to the ```Libsystem```:

* d8a0307a5d36551c641578a3bf1a7d29103df511 oct10
* 6152c1ea7f9f5beb084386db65805636173528e6 oct13
* 0419452113ebb135907257bb063cb690a4de0b52 jul11
* 99ed13680903033068fd02f49f7c7ff95df7a5e3 dec4

we can tell that the maintenance was mostly about keeping the symbol lists to be a common subset of lists generated for all supported macOS versions. The ```gen_symb_lists.sh``` introduced in this PR combined with commands above along with some documentation should be enough to perform the task.
