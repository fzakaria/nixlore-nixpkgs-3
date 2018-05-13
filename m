From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Sun, 13 May 2018 16:30:57 +0000
Message-ID: <40434.c388639133@nixpkgs.nixlore.dev>
In-Reply-To: <40434@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#issuecomment-388639133
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ceb90ac5e8ac90484d5984dc0ebdaeb7cb2b1b20 LGTM, closes #40414.

I think my #40418 is a much better fix for what 07cfa1a67e387e833fc4ee96c1484c333bd8c8fd and new `import` lines in 87957763d11a3b19b2defdfb99ca9ea4386147b0 try to do. I think we hit the same bug in the core, but I like my change more because 07cfa1a67e387e833fc4ee96c1484c333bd8c8fd looks like a work-around that duplicates a piece of `doRename`, and I just fixed `doRename`.

As to the rest, I'm not sure we should just straight up remove `rmilter`. nixos-mailserver project, for instance, depends on it.
