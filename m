From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport] nixos/containers: create veths if only IPv6 is configured
Date: Wed, 20 Mar 2019 00:52:43 +0000
Message-ID: <57899.r216486491@nixpkgs.nixlore.dev>
In-Reply-To: <57899@nixpkgs.nixlore.dev>
References: <57899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57899#pullrequestreview-216486491
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(copied from the review of the original PR)

This does not fix the actual problem. It might add the addresses to the containers network but not to the external interface.

Have a look at what I quickly hacked together on Sunday:

andir@04af592

That solved the issue for me on one of the servers I temporarily updated to 19.03/unstable.
