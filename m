From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Thu, 16 Apr 2020 15:46:37 +0000
Message-ID: <85317.c614734270@nixpkgs.nixlore.dev>
In-Reply-To: <85317@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#issuecomment-614734270
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we make unstable installs default to `20.09`? That sounds broken, I'd have expected them to start with a stateVersion of `20.03`. IMO either linking from `/var` to `/var/lib` in the migration script or gating on `20.09` are good -- AFAIK we always use the next release's stateVersion when doing backwards-incompatible changes
