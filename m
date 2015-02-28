From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing meld and leafpad results in conflicts
Date: Sat, 28 Feb 2015 00:06:19 +0000
Message-ID: <6595.c76496178@nixpkgs.nixlore.dev>
In-Reply-To: <6595@nixpkgs.nixlore.dev>
References: <6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6595#issuecomment-76496178
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I get it now. finalterm-git includes `gschemas.compiled`, which shouldn't be there. I guess this is a problem with the finalterm-git package?

Also, I set the priority of leafpad back to 0 and tried to reinstall meld and leafpad, resulting in the following conflict:

```
collision between ‘/nix/store/1l57xj9mi30a5dd9zbzdqsrqr3l7ckar-meld-3.12.3/share/icons/hicolor/icon-theme.cache’ and ‘/nix/store/1ilfj4ya0yamrh3xhwnr4rjyrdrx8ndl-leafpad-0.8.18.1/share/icons/hicolor/icon-theme.cache’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```

I guess `icon-theme.cache` shouldn't be included as well? Any example on how to fix this? I don't mind doing a PR.
