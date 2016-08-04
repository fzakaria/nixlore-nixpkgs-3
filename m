From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aircrack-ng: "airmon-ng start" complains that "iw" is not available
Date: Thu, 04 Aug 2016 16:52:41 +0000
Message-ID: <9901.c237614051@nixpkgs.nixlore.dev>
In-Reply-To: <9901@nixpkgs.nixlore.dev>
References: <9901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9901#issuecomment-237614051
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should these be runtime dependencies of aircrack?

If it needs those at runtime, you should probably use `lib.makeBinPath` and call `wrapProgram` (in `pkgs.makeWrapper` in the `installPhase`.
