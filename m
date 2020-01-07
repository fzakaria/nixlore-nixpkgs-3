From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=8F=97=EF=B8=8F_=E2=9A=A0=EF=B8=8F_Hydra_database_mai?= =?utf-8?q?ntenance_will_stop_builds_on_2020-01-07.?=
Date: Tue, 07 Jan 2020 21:28:18 +0000
Message-ID: <77152.c571781185@nixpkgs.nixlore.dev>
In-Reply-To: <77152@nixpkgs.nixlore.dev>
References: <77152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77152#issuecomment-571781185
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're watching the per-instance-metrics dashboard you'll have noticed data transfer has tapered off and then completely stalled. There is still a lot of data to transfer. `postgresql` is doing a ton of read/write operations on the receiving end still, so I expect it has to do with index generation.
