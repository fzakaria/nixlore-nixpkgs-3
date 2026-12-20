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
Message-ID: <20261220003822.48BEWJLHbaOAYSyJcO2_TUJgvE_hUTdDzGX_m4FEgc0@z>

systemd-coredumpd.service and systemd-coredump-register.service both have ExecCondition= checks which should prevent them from loading on incompatible kernels -- are you able to revert and then check `systemd-coredump --check-requirements`?

Edit: this is an upstream issue: https://github.com/systemd/systemd/issues/43963; are you still on systemd 262? nixpkgs uses 262.2 which has [the fix](https://github.com/systemd/systemd/commit/53072ada65b14fafce1acc61b37189b8690b130b).
