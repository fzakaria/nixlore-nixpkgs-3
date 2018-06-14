From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Thu, 14 Jun 2018 19:33:53 +0000
Message-ID: <41858.c397412832@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#issuecomment-397412832
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I agree that this is not declarative and it won't work when changing things up. That's why I named it `initialHomeContents`, just like `initialPassword`. I do agree it would be nice to make it declarative, but I cannot find a good middleground. If a user wants ad-hoc writable files, how can these files also be maintained by Nix without getting into some weird state where half of the Nix-declared still have contents of the declaration and half of them don't? This is why I made `initialHomeContents`.

@tenten8401 I think applying only changes would be confusing, as it has the same issues as described above. `initialHomeContents` would at least suggest that it is only applicable to the creation of home, but with a solution that allows declaring of home it would cause confusion if those files are still writable.

The alternative is still to use the same setup as `etc`. This makes the declared files read-only, just like `etc`. It will work for the applications that are compatible with read-only files, which is fine for some use-cases. Support for writable files could perhaps be added later on, depending on how well the read-only files will work.

Would this (handling home as we do with `etc`) be a viable alternative? (= does it have the potential to be merged?)
