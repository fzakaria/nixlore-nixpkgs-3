From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson sometimes generates incorrect GIR paths
Date: Sun, 18 Mar 2018 21:47:00 +0000
Message-ID: <34988.c374052376@nixpkgs.nixlore.dev>
In-Reply-To: <34988@nixpkgs.nixlore.dev>
References: <34988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34988#issuecomment-374052376
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so lets see if I understand this correctly.

We want to distinguish between two cases:
1. The link is to the `/nix/store` and we want the absolute path
2. The link is not to the nix store and we **only** want  the soname

The original pattern in `_ldd_library_pattern` will produce only sonames, correctly extracting the left hand side of the ldd output (the upstream comment for `_ldd_library_pattern` is rather confusing as it seems to use the wrong library name `libpangoft2` which doesn't produce any match at all, so I'm assuming they mean `libpangoft2-1).

Would it make sense to patch `_resolve_non_libtool` instead, so we don't have to implement control flow in a regular expression?

So something like this:
```diff
modified   giscanner/shlibs.py
@@ -123,7 +123,10 @@ def _resolve_non_libtool(options, binary, libraries):
             if line == binary.args[0] + ':\n':
                 continue
             for library, pattern in patterns.items():
-                m = pattern.search(line)
+                if line.find(' /nix/store') != -1:
+                    m = _ldd_library_nix_pattern(library).search(line)
+                else:
+                    m = pattern.search(line)
                 if m:
                     del patterns[library]
                     shlibs.append(m.group(1))
```
where `_ldd_library_nix_pattern` is specifically made to extract the absolute path. Not sure if this is relevant as you've already created a fix which should work okay as I'm assuming nix mostly runs on GNU systems? But I'm thinking it might make things easier.
