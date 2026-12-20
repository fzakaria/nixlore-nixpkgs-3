From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: add systemd-coredumpd
Date: Sun, 20 Dec 2026 00:38:22 +0000
Message-ID: <598220.c7877613521@nixpkgs.nixlore.dev>
In-Reply-To: <598220@nixpkgs.nixlore.dev>
References: <598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598220#issuecomment-7877613521
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220003822.dDZk28ZqCObaCXS1ITCX2cHqKW4TFbTDGaUfZp7xFz4@z>

systemd-coredumpd.service and systemd-coredump-register.service both have ExecCondition= checks which should prevent them from loading on incompatible kernels -- are you able to revert and then check `systemd-coredump --check-requirements`?

Edit: Can you run `/run/current-system/sw/lib/systemd/systemd-coredump --check-requirements; echo "$?"`
And also post your journal logs from the failed boot?
