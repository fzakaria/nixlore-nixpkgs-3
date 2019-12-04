From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: remove due lack of maintenance
Date: Wed, 04 Dec 2019 13:25:58 +0000
Message-ID: <74726.c561644834@nixpkgs.nixlore.dev>
In-Reply-To: <74726@nixpkgs.nixlore.dev>
References: <74726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74726#issuecomment-561644834
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you planning to integrate the libre kernel into the existing
> update infrastructure?

I'm not sure that will entirely fix this.  New kernels land in Nixpkgs
extremely quickly, and if its a new release series the Libre maintainers
might not catch up for a few hours.  So I think the way forward would be
to have a seperate update script that is also called by the kernel
update infrastructure, so in that rare case it gets updated
automatically later rather than never.

I'm happy to volunteer to write such a script.
