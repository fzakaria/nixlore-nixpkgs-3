From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jabref: 3.8.1 -> 4.3.1
Date: Fri, 01 Nov 2019 14:15:01 +0000
Message-ID: <72423.c548803190@nixpkgs.nixlore.dev>
In-Reply-To: <72423@nixpkgs.nixlore.dev>
References: <72423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72423#issuecomment-548803190
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this does not even build for me:
```
installing
cp: cannot stat 'images/icons/JabRef-icon-mac.svg': No such file or directory
builder for '/nix/store/f11615w4fpiidaj9d651ps11931yvdxl-jabref-4.3.1.drv' failed with exit code 1
error: build of '/nix/store/f11615w4fpiidaj9d651ps11931yvdxl-jabref-4.3.1.drv' failed
```

The reason we haven't updated jabref is due to several issues:
 * jabref 4+ requires javafx
 * for a long time we didn't have a javafx package
 * now we have javafx for openjdk 11+, but jabref 4 doesn't support openjdk 11

Luckily, jabref 5 seems to support java 11 now: https://github.com/JabRef/jabref/releases/tag/v5.0-alpha

If we want to update jabref, then we should directly go to jabref 5 and use openjdk 11 or 12.
