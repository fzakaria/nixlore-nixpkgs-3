From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sun, 25 Nov 2018 12:27:40 +0000
Message-ID: <50976.c441436880@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441436880
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that someone might need them. If they do, I suggest adding them to TERMINFO_DIRS in their env, which gets them searched. Not removing them from the source makes it impossible to achieve the purer behaviour, while removing them doesn't completely prevent host system terminfo from being detected, so I'm not in favour of adding them back.
