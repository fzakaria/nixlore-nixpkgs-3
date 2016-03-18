From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Fri, 18 Mar 2016 05:32:07 +0000
Message-ID: <13916.c198215374@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-198215374
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further reflecting. I think it's a better idea to not having reified configuration parameters except `primary`. There's too many possible configurations of monitors, and reifying them into Nix is probably a waste of time. Can we just have `primary` and `monitorConfig`? It's not that much of a change to go from automatic left to right, to just writing `RightOf`, `RightOf`... etc. And it allows people to have more sophisticated configurations.

I did have an idea of using a 2D matrix (list of list) to have a data structure representing monitor layout, but I realised even that's not completely foolproof due to the fact that not every monitor has the same resolution.

Also if we did reify the parameters, that would result in even greater configuration overhead, since the submodule default parameters have no effect in allowing omission.
