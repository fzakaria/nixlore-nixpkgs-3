From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Tue, 13 Aug 2019 15:42:31 +0000
Message-ID: <66422.c520890080@nixpkgs.nixlore.dev>
In-Reply-To: <66422@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#issuecomment-520890080
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see. However at the moment the package is defined in `development/compilers/icedtea-web`, should I rename the folder too?
> In this case, I'd rather submit a new PR with the package name change.
> 
> So, should I go ahead and rename everything in this PR, or would it be better merge this PR with the CE fixes and have a new PR with the package rename?
> My preference goes to the latter option, what do you think?

I'm fine going with your preference then.

The follow up should do the following:

1. rename the folder and attribute to `adoptopenjdk-icedtea-web` in `all-packages.nix`
2. any references to `icedtea_web` should be changed to the new attribute (there's only one)
3. add the alias in `aliases.nix`
```
icedtea_web = adoptopenjdk-icedtea-web; # added YYYY-MM-DD
```
