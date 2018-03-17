From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson sometimes generates incorrect GIR paths
Date: Sat, 17 Mar 2018 23:36:05 +0000
Message-ID: <34988.c373960772@nixpkgs.nixlore.dev>
In-Reply-To: <34988@nixpkgs.nixlore.dev>
References: <34988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34988#issuecomment-373960772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right it cannot be as simple as adding two slashes
```patch
--- a/giscanner/shlibs.py
+++ b/giscanner/shlibs.py
@@ -74,7 +74,7 @@
             | (?<=/)
           )
           # And finally the library itself:
-          (?:lib%s[^A-Za-z0-9_-][^\s\(\)]*)
+          (?:lib%s[^A-Za-z0-9/_-][^\s\(\)/]*)
         )
     '''
     return re.compile(pattern % (nix_store_dir, re.escape(library_name)),
```
it would just match
```
      libgweather-3.so.15 => /build/libgweather-3.28.0/build/libgweather/libgweather-3.so.15 (0x00007ffff7bae000)
                                    ^^^^^^^^^^^^^^^^^^

```
