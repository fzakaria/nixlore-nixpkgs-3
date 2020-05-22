From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 20:59:14 +0000
Message-ID: <76542.c632906768@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-632906768
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. FQDN mapping. I use DNS. I think FQDN mapping predates the use of DNS. Even when I use /etc/hosts I would map it to the external address.

@zimbatm do you rely on the FQDN being mapped to the public IP address or would `127.0.0.1`/`::1` also be ok? Currently this is probably the main potential issue of this PR as this could cause regressions to a small subset of users (hopefully an extremely small subset since this is an edge case and we already map the hostname). It is possible to override or even disable the FQDN entries, but that would require a manual change.

> Anyways, as this is mostly a module update, and not a world rebuild, it can probably target `master` just fine.

@flokli I also think that `master` should be fine but I was hoping that `staging` might provide some extra security against unexpected bugs (hopefully none but one never knows), e.g. if a test fails that isn't channel critical. But I can also target `master` if you want.
