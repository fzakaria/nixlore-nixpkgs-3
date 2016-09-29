From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confd service: change default etcd port 4001 -> 2379
Date: Thu, 29 Sep 2016 12:50:42 +0000
Message-ID: <19060.c250456604@nixpkgs.nixlore.dev>
In-Reply-To: <19060@nixpkgs.nixlore.dev>
References: <19060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19060#issuecomment-250456604
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the change in etcd itself will trip up more users.

I think this change will not be a problem for most users as I assume that if a user is running confd with the default node setting, which point to an etcd running on the local machine, the user is also using a etcd from nix which does listen only on 2379 since at least version 3.0.6.
