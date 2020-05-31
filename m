From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: fix license
Date: Sun, 31 May 2020 15:45:23 +0000
Message-ID: <88804.c636488666@nixpkgs.nixlore.dev>
In-Reply-To: <88804@nixpkgs.nixlore.dev>
References: <88804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88804#issuecomment-636488666
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so some more investigation revealed that the chronyd service in the VM just doesn't start because it's missing `/dev/ptp0` and there's a `ConditionPathExists` for `/dev/ptp0`.

It sounds like I just can't run the tests locally, so I'd appreciate someone trying it out. This setup is working for me locally, while I'm developing against CockroachDB, but I have admittedly not tried the multi-node setup.
