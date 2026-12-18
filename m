From: "ZackaryLoevseth" <ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeswitch: 1.11.1 -> 1.11.5, sofia_sip: 1.13.17 -> 1.13.20, spandsp3: 3.0.0 -> 3.1.1
Date: Fri, 18 Dec 2026 03:58:08 +0000
Message-ID: <595060.c7829658033@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060#issuecomment-7829658033
X-GitHub-Login: ZackaryLoevseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review on 1e9f138 (report above): same failures as on 1 Dec, none of them from these updates.

- Linux (x86_64, aarch64): 27 built, including freeswitch, sofia_sip, spandsp3, baresip, janus-gateway and wireshark. calls builds against sofia_sip 1.13.20, then fails at the start of checkPhase (`bwrap: setting up uid map: Permission denied`). pex-entysec fails pythonMetadataCheckPhase and ghost depends on it.
- aarch64-darwin: spandsp3, wireshark and tshark build. pyshark fails because `tshark -D` exits 13 on the runner, and dissect-cobaltstrike and python-roborock fail only through pyshark.
- x86_64-darwin: no rebuilds.
