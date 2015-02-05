From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 09:25:08 +0000
Message-ID: <6162.c73017049@nixpkgs.nixlore.dev>
In-Reply-To: <6162@nixpkgs.nixlore.dev>
References: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162#issuecomment-73017049
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It seems that under two circumstances that I know of, `install_name_tool` can fail in a harmless way, albeit with exit code 1.  The first is if the executable is not a binary; the other is if the operation would be a no-op.

However, I'm having a very difficult time finding a formulation of this command which gracefully ignores the failure, rather than simply tacking on `|| exit 0`.  Do you have any ideas, or can we do the later and open an issue to find a better method?
