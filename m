From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 05 Dec 2017 16:57:29 +0000
Message-ID: <24986.c349368608@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349368608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that would not work. `$out` points to the `onboard` directory in the nix store. We would need to use a patch like this, in order to be able to use `hunspell` backend:

```diff
=== modified file 'Onboard/SpellChecker.py'
--- Onboard/SpellChecker.py	2015-02-10 00:09:01 +0000
+++ Onboard/SpellChecker.py	2017-12-05 14:49:31 +0000
@@ -506,6 +506,10 @@
         if dicpath:
             paths.extend(dicpath.split(pathsep))
 
+        datadirs = os.getenv("XDG_DATA_DIRS")
+        if datadirs:
+            paths.extend(map(lambda datadir: os.path.join(datadir, 'hunspell'), datadirs.split(pathsep)))
+
         paths.extend(LIBDIRS)
 
         home = os.getenv("HOME")

```
