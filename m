From: "doublehp" <doublehp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i firefox provides invalid download link for SDK
Date: Wed, 25 Oct 2017 12:16:38 +0000
Message-ID: <30735.c339310595@nixpkgs.nixlore.dev>
In-Reply-To: <30735@nixpkgs.nixlore.dev>
References: <30735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30735#issuecomment-339310595
X-GitHub-Login: doublehp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, you are talking about this:

```
$ cat ~/.nixpkgs/config.nix
{
    allowUnfree = true;
    firefox = {
         enableGoogleTalkPlugin = true;
        enableAdobeFlash = true;
        jre = true;
#       icedtea = true;
    };

    chromium = {
         enablePepperFlash = true; # Chromium's non-NSAPI alternative to Adobe Flash
         enablePepperPDF = true;
   };
}
```

which explains why I was wrong and there is no egg-chicken problem, but, still does not solve the main issue.

I have also ended up in searching manually the required file, and Google gave me http://www.oracle.com/technetwork/java/javase/downloads/java-archive-javase8-2177648.html?printOnly=1 ... which still does not really solve the bug: nix-env provides an invalid link. But this archive link could help you fixing it, and develop a long term workaround.
