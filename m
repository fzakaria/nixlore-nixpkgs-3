From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Sun, 30 Jun 2019 13:00:05 +0000
Message-ID: <63613.c507034445@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-507034445
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy you mind if I cherry-pick this into https://github.com/NixOS/nixpkgs/pull/60219/commits ?

I'm pretty heavily rewriting the letsencrypt module, and having two diverging branches might cause trouble . Might be better to integrate this into my PR so that we won't have issues merging later on.

Keeping both `lego` and `simp_le` around sounds a bit too complicated to my taste.    But breaking existing installations (especially ones usig the `plugins` option) is less than ideal

Another option:
Create a new nixos modules  `services.lego`   and keep the old one around. This way, we don't break old workflows...  Though i'm not sure if that's ideal
