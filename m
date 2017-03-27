From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression on 17.03: firefox 52 tabs keep on crashing
Date: Mon, 27 Mar 2017 09:56:26 +0000
Message-ID: <24295.c289407760@nixpkgs.nixlore.dev>
In-Reply-To: <24295@nixpkgs.nixlore.dev>
References: <24295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24295#issuecomment-289407760
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mozilla chooses a staged rollout for e10s, so with a clean profile you always start with e10s disabled, but after some time (days/weeks) it will switch to e10s unless you have incompatible addons. With version 52 they are going more aggressive by also switching if you have any addons which have "unknown" e10s support, forcing addons to be explicit about support.

Anyway, we cannot count on e10s being something that users choose by themselves. It will turn on by itself in a while.
