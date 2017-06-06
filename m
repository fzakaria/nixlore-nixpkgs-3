From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Tue, 06 Jun 2017 09:53:46 +0000
Message-ID: <24744.c306437920@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-306437920
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa I can't answer conclusively, but I suspect it won't be as trivial as using the exiting scripts.

The right approach is likely to first do a proper reads through all things nixpkgs does to `ld` or `gold`, and then check which of those have to be done to `lld` as well.

For example, I know that `lld` searches through some default paths. We probably want to patch them out, or pass flags so that it doesn't do that.
