From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Thu, 06 Aug 2020 21:54:31 +0000
Message-ID: <86273.c670210824@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-670210824
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it was just a placebo! I can't get an actual boot up time improvement from this change. I had been using `critical-chain` (which defaults to default.target, which is definitely not the thing to look at) + approximate timings, and thought it had a noticeable effect. But now, it seems like it's just changing when "multi-user.target" finishes - not SDDM. I may have had some messed up plymouth settings back then that interfered in some way (it might have had `after = [ "multi-user.target" ]` in plymouth-quit.target).

There may still be an argument for making multi-user.target happen earlier. We don't have many `After = multi-user.target` in NixOS, but it may be used in some service files out there.
