From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: Switch back to builtin Heimdal Kerberos
Date: Thu, 23 Jul 2020 10:59:35 +0000
Message-ID: <85362.c662943527@nixpkgs.nixlore.dev>
In-Reply-To: <85362@nixpkgs.nixlore.dev>
References: <85362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85362#issuecomment-662943527
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more clear: I don't think a regression test is feasible, since it would require setting up an ActiveDirectory (not supported by the module and impossible because of #86002), creating GPOs, and assigning them to computers.
For the test, I'd either have to run a Windows VM, join the AD, and see the GPOs not getting applied, or painfully reverse engineer the correct RPC calls from samba (and probably wireshark).
I doubt this problem will occur again since we are currently running Samba ADs on customer sites and we'd probably notice regressions very quickly ;)
