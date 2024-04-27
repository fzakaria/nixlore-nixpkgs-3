From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Sat, 27 Apr 2024 17:41:10 +0000
Message-ID: <67598.r2026696075@nixpkgs.nixlore.dev>
In-Reply-To: <67598@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598#pullrequestreview-2026696075
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fully agree this change is a good idea but because of the high usage, I instead vote for making the change retro-compatible.

From a quick GitHub search, there are a lot of repositories using dnsmasq and most of them set this option to `true` and others to `false`. So they implicitly rely on this option working the way it does.

Having the DNS settings change under your feet is one of the worst possible thing to happen and is usually hard to debug.
