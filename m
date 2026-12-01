From: "ZackaryLoevseth" <ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeswitch: 1.11.1 -> 1.11.5, sofia_sip: 1.13.17 -> 1.13.20, spandsp3: 3.0.0 -> 3.1.1
Date: Tue, 01 Dec 2026 08:05:19 +0000
Message-ID: <595060.c7304857162@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060#issuecomment-7304857162
X-GitHub-Login: ZackaryLoevseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201080519.xUWkkrYBVEHYhuRMhxYe4dTz6esyBYc8iTCNskQ8xQg@z>

nixpkgs-review (no `--tests`) on 0a43111: https://github.com/ZackaryLoevseth/nixpkgs-review-gha/actions/runs/46581649967

- Linux (x86_64, aarch64): 28 built, including freeswitch, sofia_sip, spandsp3, baresip, janus-gateway, osmo-sip-connector and wireshark. calls builds and links against the new sofia_sip, then fails at the start of checkPhase (`bwrap: setting up uid map: Permission denied`). pex-entysec fails pythonMetadataCheckPhase and ghost depends on it; neither is touched by these updates.
- aarch64-darwin: spandsp3, wireshark and tshark build with the libtoolize fix. pyshark fails 4 of 71 tests (`test_get_dumpcap_interface_parameter`) because `tshark -D` exits 13 (`WS_EXIT_PCAP_ERROR`) on the runner; Hydra builds pyshark on aarch64-darwin on master. dissect-cobaltstrike and python-roborock fail only through pyshark.
- x86_64-darwin: no rebuilds.
