From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Sun, 26 Apr 2020 17:08:06 +0000
Message-ID: <86067.c619586870@nixpkgs.nixlore.dev>
In-Reply-To: <86067@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#issuecomment-619586870
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a remaining question: I'd like to provide the user with an example let's encrypt setup. 

Something along the lines of

```
security.acme = {
    email = "your@email.com";
    acceptTerms = true;
    certs = {
      "your.domain.com" = {
        webroot = "/var/www/your.domain.com";
        email = "your@email.com";
        allowKeysForGroup = true;
        group = "sslcertgr";
        extraDomains."chat.domain.com" = null;
        extraDomains."upload.domain.com" = null;
        extraDomains."conference.domain.com" = null;
      };
    };
  };
```

Where should I put this? I first thought about adding an example setup in the nixos manual, but I'm not sure people will end up reading it. Do you have any idea about were to put that?

---------------

Side note: I just realized @mmilata has been bumping prosody to 0.11.5 in the meantime (I missed that commit, I actually started this PR about a month ago, took me quite some time to fix the nixos test)! Will remove this duplicate bump from the PR in a sec.
