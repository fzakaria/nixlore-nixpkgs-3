From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-open: init at 1.3.0
Date: Sun, 16 Apr 2017 16:09:38 +0000
Message-ID: <24938.c294359725@nixpkgs.nixlore.dev>
In-Reply-To: <24938@nixpkgs.nixlore.dev>
References: <24938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24938#issuecomment-294359725
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre LGTM. Since this is a bash script, you *could* patch the source directly to avoid the indirection, but your solution is pretty standard.

I notice that the script also has implicit dependencies on `xdg-open` and `(e)grep`. The latter can be safely assumed, but `xdg-open` may need to be added as well. You can use the `makeBinPath` helper (from `stdenv.lib`) for convenience.
