From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS VMs: `boot.tmpOnTmpfs` tmpfs masks 9P mount-points
Date: Fri, 30 Dec 2016 11:43:58 +0000
Message-ID: <21490.c269762524@nixpkgs.nixlore.dev>
In-Reply-To: <21490@nixpkgs.nixlore.dev>
References: <21490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21490#issuecomment-269762524
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably shouldn't be marked as `neededForBoot` but I don't immediately see why won't it work even then. Just to be sure, try it without this option -- would it work? 

EDIT: Seems like it _is_ needed after all because `/tmp/xchg` is mounted as `neededForBoot`, disregard that.

-- 
Nikolay.
