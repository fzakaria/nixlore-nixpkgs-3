From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: 0.25.3 -> 0.26
Date: Wed, 10 Jan 2018 12:55:06 +0000
Message-ID: <33680.c356594300@nixpkgs.nixlore.dev>
In-Reply-To: <33680@nixpkgs.nixlore.dev>
References: <33680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33680#issuecomment-356594300
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue is due to purity problems on Darwin.

I tried:

```diff
diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 0c0f55e6337..f21e4a3f51b 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -7,6 +7,7 @@
 , emacs
 , ruby
 , which, dtach, openssl, bash, gdb, man
+, darwin
 }:
 
 with stdenv.lib;
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     ruby  # (optional) ruby bindings
     which dtach openssl bash  # test dependencies
   ]
-  ++ optional stdenv.isDarwin fixDarwinDylibNames
+  ++ optionals stdenv.isDarwin [ fixDarwinDylibNames darwin.apple_sdk.frameworks.CoreFoundation ]
   ++ optionals (!stdenv.isDarwin) [ gdb man ]; # test dependencies
 
   postPatch = ''
```

but didn't seem to help. I think we can merge as-is.
