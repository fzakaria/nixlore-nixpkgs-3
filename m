From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: slow fixup for symlink-heavy packages
Date: Thu, 31 Dec 2026 14:21:09 +0000
Message-ID: <605092.c8256475487@nixpkgs.nixlore.dev>
In-Reply-To: <605092@nixpkgs.nixlore.dev>
References: <605092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605092#issuecomment-8256475487
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess something like this could work. Pre-filter the symlinks directly in the find command (symlinks whose target is not readable or contains the name of the build dir). Brings down the check in papirus-icon-theme from ~6min to well under a second
```diff
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -71,7 +71,7 @@ noBrokenSymlinks() {
     else
       nixDebugLog "the symlink $path is irreflexive and points to a target which exists"
     fi
-  done < <(find "$output" -type l -print0)
+  done < <(find "$output" -type l \( ! -readable -o -lname "*/${TMPDIR##*/}/*" \) -print0)

   if ((numDanglingSymlinks > 0 || numReflexiveSymlinks > 0 || numUnreadableSymlinks > 0)); then
     nixErrorLog "found $numDanglingSymlinks dangling symlinks, $numReflexiveSymlinks reflexive symlinks and $numUnreadableSymlinks unreadable symlinks"
```
