From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] No Net::Ping test in building perl-5.16.3
Date: Thu, 30 Jan 2014 01:40:58 +0000
Message-ID: <1632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1632
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to some firewall restriction, Net::Ping tests while buiding perl caused failure with the following error: 

```
Failed 6 tests out of 2173, 99.72% okay.
    ../dist/Net-Ping/t/120_udp_inst.t
    ../dist/Net-Ping/t/130_tcp_inst.t
    ../dist/Net-Ping/t/140_stream_inst.t
    ../dist/Net-Ping/t/150_syn_inst.t
    ../dist/Net-Ping/t/450_service.t
    ../dist/Net-Ping/t/510_ping_udp.t
### Since not all tests were successful, you may want to run some of
### them individually and examine any diagnostic messages they produce.
### See the INSTALL document's section on "make test".
```

This patch removes Net-Ping tests from perl source code base.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1632
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
