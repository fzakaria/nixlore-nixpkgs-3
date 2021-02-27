From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sat, 27 Feb 2021 09:14:39 +0000
Message-ID: <85039.c787041780@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-787041780
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.rasdaemon` occasionally fails with
`ras-mc-ctl: Error: mc_event table missing from /var/lib/rasdaemon/ras-mc_event.db. Run 'rasdaemon --record'.`

the error injection tests also get this error occasionally (though it doesn't register as a test failure)
and in addition to the failures presumed to be due to being in a VM,
also consistently detect disk errors like this, of which i have no understanding
`7 2021-02-27 09:08:57 +0000 error: dev=0:0, sector=-1, nr_sector=0, error='I/O error', rwbs='N', cmd='',`

(side note, while currently only the error inject config needed for each test is patched into the kernel for each test
it may be a good idea to lump them together and use the same patch for each test so only 1 kernel has to be built for all 3 tests)
