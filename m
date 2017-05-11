From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 11 May 2017 16:34:21 +0000
Message-ID: <25610.c300845459@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-300845459
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, so with the above changes, I've added a `keybase` service - there wasn't much to be done here.  
In light of that, I've then added a requirement of the `keybase` service for the `kbfs` service, such that:  
- If `kbfs` starts, but `keybase` isn't up, it'll start it (`kbfs` automatically retries in a loop if `keybase` isn't up initially)
- If `keybase` stops gracefully/ungracefully, `kbfs` is automatically stopped (as it can't survive without it).  

I've also enabled the `keybase` service at the end of the `kbfs` implementation, is this good practice?

Cheers for pointing this out @peterhoeg - bit silly of me not to notice :wink:
