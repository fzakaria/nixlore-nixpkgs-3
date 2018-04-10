From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Tue, 10 Apr 2018 23:22:10 +0000
Message-ID: <35194.c380278016@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-380278016
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't say re:darwin.  There's a top-level attribute for the package providing `getconf` so I suggest using that.  If `getconf` is not available on Darwin (perhaps doesn't make sense), it probably makes sense to provide whatever behavior was used here on Darwin previously or mark the package broken if it turns out rabbitmq-server has a hard dependency on a utility that isn't available.
