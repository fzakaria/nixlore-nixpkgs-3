From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 15:50:39 +0000
Message-ID: <12962.c193309474@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193309474
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I figured it out. What I want is:

```
(emacsPackagesNg.override (super: self: super.melpaPackages)).emacsWithPackages (p: with p; [magit]);
```

That was easy! :smile:
