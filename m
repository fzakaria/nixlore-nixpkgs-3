From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: fetch source from actively maintained debian repo
Date: Tue, 12 Jan 2016 11:27:00 +0000
Message-ID: <12259.c170882071@nixpkgs.nixlore.dev>
In-Reply-To: <12259@nixpkgs.nixlore.dev>
References: <12259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12259#issuecomment-170882071
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep

```
nix-build -A w3m-nox
```

fails. Are you sure that `--enable-image=${optionalString x11Support
"x11,"}fb` or something like it no longer works? Because if not, then it
seems that `no-x11.patch` (which made previous w3m work in
framebuffer/KMSed linux terminal) should be updated to silence some
headers in `x11_w3mimg.c` (or, possibly, a bigger piece of that file).
