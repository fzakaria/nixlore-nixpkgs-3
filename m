From: "drvirgilio" <drvirgilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] new package: clash
Date: Sat, 15 Nov 2014 22:06:23 +0000
Message-ID: <4548.c63194647@nixpkgs.nixlore.dev>
In-Reply-To: <4548@nixpkgs.nixlore.dev>
References: <4548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4548#issuecomment-63194647
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clash is a functional hardware description language based on haskell. It is able to synthesize high level hardware description into VHDL. The problem seems to be upstream. There's a bug where it ignores the `-package-db` flag. See https://github.com/christiaanb/clash2/issues/35. So `CLaSH.Prelude` is being loaded by the REPL but it is not being used in synthesis.
