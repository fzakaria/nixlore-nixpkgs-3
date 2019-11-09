From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: add pg_query
Date: Sat, 09 Nov 2019 18:22:58 +0000
Message-ID: <72967.c552124743@nixpkgs.nixlore.dev>
In-Reply-To: <72967@nixpkgs.nixlore.dev>
References: <72967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72967#issuecomment-552124743
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of passing a custom gemConfig to pghero in that case?

On the other hand it's not a new problem, we have the same issue with libv8 and other gems, ... so it's unfair of me to block you on that issue.

When putting the whishful thinker hat on, ideally I would like the ruby gems to include what external files they want to download in their gemspec metadata, and standardize where those would be downloaded on disk. If that were the case, bundix could do the prefetch-url dance and then place it in the right place for us at runtime.
