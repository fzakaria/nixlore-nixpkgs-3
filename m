From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 2.1.0 -> 2.1.2
Date: Fri, 09 Sep 2016 06:26:30 +0000
Message-ID: <18434.c245830111@nixpkgs.nixlore.dev>
In-Reply-To: <18434@nixpkgs.nixlore.dev>
References: <18434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18434#issuecomment-245830111
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to waste your time, guys!

I had initially added the package privately in my `configuration.nix` to test it, then when I made this change in nixpkgs I forgot to add the new hash. 

I have now added the right hash, tested to build and run slack inside the repo:

``` bash
$ cd path/to/nixpkgs-repo/
$ grep "sha256" pkgs/applications/networking/instant-messengers/slack/default.nix
        sha256 = "0bmz9d0p6676lzl4qxy6xmcampr2ilkc0mhh67860kcxjaz6sms6";
$ nix-build -A slack
$ file result
result: symbolic link to /nix/store/yfk1cnrgrn7v1ya0dcdv72jvfi6xs24r-slack-2.1.2
$ result/bin/slack --version
2.1.2
```

@NeQuissimus I can confirm that clicking directly on links and right clicking and selecting "open link" opens the default browser. (I thought it didn't work first, because firefox wouldn't open for me. But it turns out firefox is started by `xdg-open` but crashes directly with the error in #16779. I thought I'd mention that in case someone else encounters the same problem and thinks it's related to slack itself.)
