From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] libopenmpt: 0.8.10 -> 0.8.11
Date: Sat, 02 Jan 2027 15:09:38 +0000
Message-ID: <610030.r6590696499@nixpkgs.nixlore.dev>
In-Reply-To: <610030@nixpkgs.nixlore.dev>
References: <610030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610030#pullrequestreview-6590696499
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked onto release-26.11, builds fine.

> - [**Sec**] MO3: When building with libvorbis, shared OGG sample headers could lead to a vector out-of-bounds read by one item (r26143, r26181, r26226).
> - [**Sec**] MO3, OXM: Potential crash due to inconsistent state in libvorbis when reading malformed Vorbis samples (r26231).
> - [**Sec**] MED: Possible crash due to out-of-bounds read with MED arpeggio after switching to a new instrument with tone portamento (r26174).
> - [**Sec**] Possible crash due to division-by-zero when trying to play a malicious MPTM file with extremely high ticks per row count (r26237).
> - [**Sec**] The SymMOD Echo DSP plugin could cause potential out-of-bounds reads and writes when using an extremely small (close to 0) `play.tempo_factor` ctl value (r26322).
> - [**Sec**] The DMO Echo DSP plugin could cause potential out-of-bounds reads and writes when requesting an extremely high (> 2 GHz) output sample rate (r26325).

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
