From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] No Net::Ping test in building perl-5.16.3
Date: Thu, 30 Jan 2014 07:56:20 +0000
Message-ID: <1632.c33666810@nixpkgs.nixlore.dev>
In-Reply-To: <1632@nixpkgs.nixlore.dev>
References: <1632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1632#issuecomment-33666810
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, builders aren't supposed to access network, and in chroot builds it even isn't possible, which is what we're doing for Linux builds on Hydra. I wonder why the tests are skipped there and not for you.

```
dist/Net-Ping/t/100_load ...................................... ok
dist/Net-Ping/t/110_icmp_inst ................................. ok
dist/Net-Ping/t/120_udp_inst .................................. skipped
dist/Net-Ping/t/130_tcp_inst .................................. skipped
dist/Net-Ping/t/140_stream_inst ............................... skipped
dist/Net-Ping/t/150_syn_inst .................................. skipped
dist/Net-Ping/t/190_alarm ..................................... skipped
dist/Net-Ping/t/200_ping_tcp .................................. skipped
dist/Net-Ping/t/250_ping_hires ................................ skipped
dist/Net-Ping/t/300_ping_stream ............................... skipped
dist/Net-Ping/t/400_ping_syn .................................. skipped
dist/Net-Ping/t/410_syn_host .................................. skipped
dist/Net-Ping/t/450_service ................................... skipped
dist/Net-Ping/t/500_ping_icmp ................................. ok
dist/Net-Ping/t/510_ping_udp .................................. skipped
```
