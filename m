From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pptp package contains pptpsetup, which references pptpd, but not pptpd
Date: Thu, 10 Dec 2015 01:13:59 +0000
Message-ID: <11563.c163455217@nixpkgs.nixlore.dev>
In-Reply-To: <11563@nixpkgs.nixlore.dev>
References: <11563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11563#issuecomment-163455217
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, pptpsetup  should be patched to replace

```
`which pppd`
```

by `${pptp}/bin/pptp`
