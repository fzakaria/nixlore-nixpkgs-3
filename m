From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cef-binary: add libpulseaudio to runpath
Date: Fri, 01 Jan 2027 16:04:01 +0000
Message-ID: <592714.r6584457980@nixpkgs.nixlore.dev>
In-Reply-To: <592714@nixpkgs.nixlore.dev>
References: <592714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592714#pullrequestreview-6584457980
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, runpath change looks right.

Needs a rebase. On master `libpulseaudio` is the only library left in readest's `LD_LIBRARY_PATH`. This PR makes that unnecessary. You can remove the whole `--prefix LD_LIBRARY_PATH` line and the `libpulseaudio` input at the top of the file.

Reviewed-by: 0x48piraj <0x48piraj@users.noreply.github.com>
