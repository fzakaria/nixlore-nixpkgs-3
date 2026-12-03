From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 23:03:03 +0000
Message-ID: <595036.r6180102101@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#pullrequestreview-6180102101
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203230303.U3TVk6Fg_nEvPCXSjphs-RyrSRuZHo_YJlB-vGgkchI@z>

Changes requested.

3 more changes aside from the comments below:

- if possible install libraries and binaries to `$out/libexec/` instead of `$out/libexec/mocktail/` (the cmake might be hardcoded to add that mocktail dir, so not a blocker)
- ~~there are other binaries aside from `mocktail`, I'm not sure whether those are completely internal or user facing? if the latter make sure to symlink to them in `$out/bin/` (and possibly also make `nightcap_*` symlinks)~~
- ~~are the other libraries left currently in the mocktail dir also some pinned version? if so, remove them from `buildInputs`; if not, remove them from the directory~~

the crossed out ones are explained by @CoderDayton below, the suggestions still stand
