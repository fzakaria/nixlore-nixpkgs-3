From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Fri, 20 Sep 2019 12:29:20 +0000
Message-ID: <48811.r291130721@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#pullrequestreview-291130721
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. However, I do not think that this is the best fix going forward. You should instead set `networking.useDHCP` to `false` and configure only the interfaces you want. We should eventually make `networking.useDHCP = true` incompatible with `networking.useSystemd = true`.

What do you think about that?
