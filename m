From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Tue, 07 Apr 2020 12:12:56 +0000
Message-ID: <84409.c610350539@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-610350539
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/var/lib/acme/.lego/`

I think this is really ugly. The system certificates are installed in a well-known path (`/var/lib/acme`) and they shouldn't be in a hidden directory, even worse, whose name dependes on an implementation detail (the name of the acme client). This will break again next time the acme client will be changed.

Can we get rid of it somehow?
