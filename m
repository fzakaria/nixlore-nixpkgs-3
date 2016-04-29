From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Fri, 29 Apr 2016 09:20:26 +0000
Message-ID: <14907.c215666735@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215666735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would filter unusual variable names anyway, probably like this:

``` diff
-    # Select all environment variables that start with a lowercase character.
-    # Will not work with nix attribute names (and thus env variables) containing '\n'.
-    for envVar in $(set | sed -e $'s/^\([a-z][^=]*\)=.*/\\1/; t \n d'); do
+    # Select all environment variables that start with a lowercase character
+    # and only contain reasonable characters (see grep below).
+    # We need to be careful due to vars with multi-line contents, etc.
+    for envVar in $(env -0 | cut -z -d= -f1 | grep -z '^[a-z][a-zA-Z0-9_]*$' | tr '\000' ' '); do
```
