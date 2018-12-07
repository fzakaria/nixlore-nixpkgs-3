From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: disable parallel building
Date: Fri, 07 Dec 2018 07:21:51 +0000
Message-ID: <51644.r182573059@nixpkgs.nixlore.dev>
In-Reply-To: <51644@nixpkgs.nixlore.dev>
References: <51644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51644#pullrequestreview-182573059
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So we hit this close to a 100% on `aarch_64` which are mostly build with at least `-j8`, but much less on `x86_64`, which is mostly built with `-j4`, but it does happen: [here's a x86_64 failure from staging-next with -j8](https://hydra.nixos.org/build/85396721). That suggests we could limit jobs to 4, but I can't find any simple way to do that. So I'd say it's best to just disable.

Reviewed-by: hedning <hedning@users.noreply.github.com>
