From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [security] matrix-synapse: 1.1.0 -> 1.2.1
Date: Sat, 27 Jul 2019 12:46:52 +0000
Message-ID: <65463.c515681559@nixpkgs.nixlore.dev>
In-Reply-To: <65463@nixpkgs.nixlore.dev>
References: <65463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65463#issuecomment-515681559
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess it's an upgrade to postgresql that's slowed down startup, and so when running in a VM in a VM (@grahamc's guess last time I asked was it was due to an ofborg runner running inside a VM) it goes over the startup timeout.

Anyway, there is no regression compared to current master, and this looks like a postgresql issue, so I'm going to merge this for now and poke @ocharles @thoughtpolice @danbst in case they have some idea of why this might be happening with postgresql on ofborg and/or whether they saw similar things happening with the postgresql tests. :)
