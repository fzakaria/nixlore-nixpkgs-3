From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Tue, 28 Aug 2018 15:05:15 +0000
Message-ID: <10183.c416621966@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-416621966
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather say nscd because it caches result. myhostname loads its information from the operating system and is stateless itself: https://github.com/systemd/systemd/blob/master/src/nss-myhostname/nss-myhostname.c#L88 `mymachines` only returns results for containers/vms registered via machined.
