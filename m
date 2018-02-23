From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups service: fix printing for chrome
Date: Fri, 23 Feb 2018 10:25:52 +0000
Message-ID: <35190.c367970508@nixpkgs.nixlore.dev>
In-Reply-To: <35190@nixpkgs.nixlore.dev>
References: <35190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35190#issuecomment-367970508
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, found it -- we indeed have a broken configuration in CUPS:

```
#define CUPS_STATEDIR "/run"
#define CUPS_DEFAULT_DOMAINSOCKET "/run/cups.sock"
```

I'd say rather than fixing NixOS we should fix this in CUPS to give it a separate directory in `/run`. It can be created using systemd's `RuntimeDirectories`.
