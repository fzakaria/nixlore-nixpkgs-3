From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc` handling (`overlayfs`, with case study on a non-NixOS Nix-based system)
Date: Mon, 17 Apr 2017 17:32:30 +0000
Message-ID: <24967.c294536073@nixpkgs.nixlore.dev>
In-Reply-To: <24967@nixpkgs.nixlore.dev>
References: <24967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24967#issuecomment-294536073
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With multi-second race windows there is a chance that a random user-started tool will read an intermediate state. Union-mount approach can also be made faster than creating/removing many symlinks, so atomicity is not the only point.
