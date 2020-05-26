From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Tue, 26 May 2020 01:01:32 +0000
Message-ID: <84146.c633757605@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-633757605
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I see it, there are 2 problems with the current situation:

1. Many times more flexibility is needed than what ensureXX supports (ie, creating a role with a given password for pg)

2. initialScript isn't expected to be idempotent and thus changing it after it has run once, has no effect.


Writing idempotent sql is hard and thus people will inevitably end up writing custom sql for their special cases anyway.
