From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 10 Oct 2019 19:08:54 +0000
Message-ID: <70910.c540733679@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-540733679
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, I seem to have misunderstood. So tf 1.15 can work as tf1 or tf2 while tf 2.0.0 can only work as tf2. But tf 1.15  still won't be able to execute tf 2.0 entirely without modification since you need to actively enable the tf2 features.

What a mess. So in that case its probably best to wait for 1.15 to be released (currently in rc3) and ship that first. Then maybe after a month or two, when the core infrastructure had time to adapt (for example sonnet 2.0 is still in beta) do the 2.0 update.
