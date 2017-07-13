From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for gnupg agent module
Date: Thu, 13 Jul 2017 22:21:44 +0000
Message-ID: <26888.r49923263@nixpkgs.nixlore.dev>
In-Reply-To: <26888@nixpkgs.nixlore.dev>
References: <26888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26888#pullrequestreview-49923263
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the preferred solution is to just override the upstream units. Putting gnupg in `systemd.packages` works just fine for user units. We're just not reloading the systemd user instances on a system switch.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
