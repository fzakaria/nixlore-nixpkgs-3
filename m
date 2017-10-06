From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase to 1.0.33
Date: Fri, 06 Oct 2017 21:23:36 +0000
Message-ID: <30098.c334873616@nixpkgs.nixlore.dev>
In-Reply-To: <30098@nixpkgs.nixlore.dev>
References: <30098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30098#issuecomment-334873616
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I think I found the issue.  I was accidentally running the keybase service manually rather than via systemd which allowed the kbfs service to start fine.  The fix is here: https://github.com/carlsverre/nixpkgs/commit/baf5c6ed3135e1371088d5f4db1805f92dc6dce2

Looks like `keybase service` now fork-exes at start.  The `-d` flag prevents this.
