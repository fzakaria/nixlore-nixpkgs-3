From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update quicklisp packages
Date: Fri, 04 Aug 2017 06:33:16 +0000
Message-ID: <27829.c320168261@nixpkgs.nixlore.dev>
In-Reply-To: <27829@nixpkgs.nixlore.dev>
References: <27829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27829#issuecomment-320168261
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice workaround, I expected something worse would be needed. But I think `iolib/syscalls` gets listed but doesn't build because it needs `split-sequence` and thiis doesn't get detected for some reason (probably some transitivity catch, together with the entire question of `iolib` being a single tarball with many systems). Any ideas about further cheap workarounds? (Just adding an override seems to work).
