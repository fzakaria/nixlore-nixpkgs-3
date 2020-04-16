From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 13:37:13 +0000
Message-ID: <85368.c614657841@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-614657841
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we also chown the permission of existing directories?

Yes, in users-groups.

> Regarding `/srv` is there a reason we should not stick to upstream's
> default of choosing their location. In my experience this makes it
> easier for users (relying on upstream documentation) and third-party
> tools that make assumption where data is stored.

I just don't think it needs to be globally created by systemd.  It's
trivial for individual users (or modules!) to ensure /srv exists if they
want it, but I don't want a useless empty top-level directory on my
system if nothing is using it.  We got along fine without it until
January of this year.
