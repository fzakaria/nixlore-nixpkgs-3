From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar in the stdenv links against impure frameworks on darwin
Date: Tue, 05 Mar 2019 18:58:37 +0000
Message-ID: <56591.c469814505@nixpkgs.nixlore.dev>
In-Reply-To: <56591@nixpkgs.nixlore.dev>
References: <56591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56591#issuecomment-469814505
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the way impure system frameworks currently work breaks with sandboxing. Anything with impure runtime dependencies will break. I've been using a slightly more relaxed sandbox for a while which avoids this issue.

```
extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib /private/tmp /private/var/tmp /usr/bin/env
```

However this particular case shouldn't be using impure frameworks at all, tar from the stdenv doesn't link against swift-corefoundation for some reason.

```bash
# pkgs.gnutar
$ otool -l /nix/store/pcqwzk22fsf4c90fhc5iwayqkhwy6aba-gnutar-1.31/bin/tar
Load command 15
          cmd LC_RPATH
      cmdsize 96
         path /nix/store/mnr82qqf4pkwbvzpvkzp9lcxb6f0b456-swift-corefoundation/Library/Frameworks (offset 12)
```
```bash
# pkgs.stdenv.__bootPackages.gnutar
$ otool -l /nix/store/64v13d0ggyw7gy0aym562xnrcvg97vs5-gnutar-1.31/bin/tar
 
```
