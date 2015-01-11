From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does it make sense for propagatedBuildInputs to get written out in fixupPhase?
Date: Sun, 11 Jan 2015 16:27:00 +0000
Message-ID: <5483.c69500164@nixpkgs.nixlore.dev>
In-Reply-To: <5483@nixpkgs.nixlore.dev>
References: <5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5483#issuecomment-69500164
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way we do propagation in stdenv (so far), it's in fact a per-output property. I think in some cases it might be useful to have different stuff propagated in different outputs.

_In the multiple-output progress I was putting `propagatedBuildInputs` into the default -dev output (only)._
