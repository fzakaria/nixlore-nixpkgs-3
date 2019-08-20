From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ease the use of `perf probe`
Date: Tue, 20 Aug 2019 07:21:04 +0000
Message-ID: <66924.c522888641@nixpkgs.nixlore.dev>
In-Reply-To: <66924@nixpkgs.nixlore.dev>
References: <66924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66924#issuecomment-522888641
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usage of perf is not pleasant, thus I reopen the issue to discuss how to make it more straightforward.
since the CLI get long. I wonder if we should not patch the perf source to not have to run this kind of command
`perf --debug verbose probe -k /nix/store/5am9gvlr7wkcwy48kibhvq16l624iw6h-linux-5.1.0-mptcp_v0.96.0-dev/vmlinux -m /run/booted-system/kernel-modules -s /home/teto/mptcp 'tcp_cong_avoid_ai tp->snd_cwnd_clamp'

Also using compressed modules seem to trouble perf. Maybe with a nixos module we could add some warnings checking for MODULE_COMPRESS settings etc
