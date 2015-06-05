From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Fri, 05 Jun 2015 15:43:54 +0000
Message-ID: <8186.c109335148@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-109335148
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just checked that with a recent version of `nixpkgs` (where `fetch-builder.sh` doesn't even exist anymore), there is a more user-friendly error message shown when a package doesn't include `Cargo.lock` (explaining why it is needed):

```
Using rust registry from /nix/store/2fd4haxsw3j7d1gjbqn6p3x3vq8jp6mg-rustRegistry-2015-05-19-6280837
ERROR: The Cargo.lock file doesn't exist

Cargo.lock is needed to make sure that depsSha256 doesn't change
when the registry is updated.
```
