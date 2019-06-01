From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 23:42:31 +0000
Message-ID: <61978.c497985978@nixpkgs.nixlore.dev>
In-Reply-To: <61978@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#issuecomment-497985978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that probably has something to do with the `/usr` paths https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-487780769

Looking at https://github.com/mike-fabian/ibus-table/blob/7bf7a90d189364678a53aad1149246b5bff3a2e8/engine/ibus_table_location.py#L52, I wonder how does it even work when we are unsetting the env vars. I would expect a crash.
