From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cjdns module enhancments
Date: Wed, 26 Oct 2016 16:06:05 +0000
Message-ID: <19875.c256397014@nixpkgs.nixlore.dev>
In-Reply-To: <19875@nixpkgs.nixlore.dev>
References: <19875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19875#issuecomment-256397014
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it fix /etc/hosts generation? This did not work correctly last time I tried, e.g. the same host was added several time instead of many hosts added once each.

The keys in the input attrset are unique by construction and we traverse it only once, so I'm fairly confident the output will contain at most one entry per peer. Please test if you can. I failed to realize there was an actual bug in the original.
