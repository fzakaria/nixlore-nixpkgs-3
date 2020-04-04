From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Sat, 04 Apr 2020 11:34:58 +0000
Message-ID: <84160.c609014965@nixpkgs.nixlore.dev>
In-Reply-To: <84160@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#issuecomment-609014965
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eh, I don't think there's a clean way to split this into two commits. It should probably be squashed to one but I've forced-pushed this enough times for one night.

It's OK don't mind it.

> I'm not sure what to do about removing quaternion-git. Do I do that in top-level/aliases.nix ?

I'd apply this patch, for both quaternion-git and libqmatrixclient:

```patch
diff --git i/pkgs/top-level/aliases.nix w/pkgs/top-level/aliases.nix
index 88e7d4d9e84..f77bf5374c8 100644
--- i/pkgs/top-level/aliases.nix
+++ w/pkgs/top-level/aliases.nix
@@ -33,6 +33,8 @@ in
   ### Deprecated aliases - for backward compatibility
 
 mapAliases ({
+  quaternion-git = throw "quaternion-git has been removed in favor of the stable version 'quaternion'"; # added 2020-04-04
+  libqmatrixclient = throw "libqmatrixclient was renamed to libQuotient"; # added 2020-04-04
   PPSSPP = ppsspp; # added 2017-10-01
   QmidiNet = qmidinet;  # added 2016-05-22
   accounts-qt = libsForQt5.accounts-qt; # added 2015-12-19
```

With the commit message:

```
aliases: throw messages for libqmatrixclient and quaternion-git
```

And another commit removing libqmatrixclient with the message:

```
libqmatrixclient: remove at 0.4.2.1 & 0.5.2
```
