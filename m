From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kupfer 319 fails to build in unstable
Date: Sat, 04 May 2019 12:18:07 +0000
Message-ID: <60498.c489321955@nixpkgs.nixlore.dev>
In-Reply-To: <60498@nixpkgs.nixlore.dev>
References: <60498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60498#issuecomment-489321955
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a symptom of https://github.com/NixOS/nixpkgs/issues/56943.

Unfortunately simply applying the suggested fix did not make `kupfer` build again as there was *another* separate issue with the `kupfer` build which if I had to guess is a symptom of https://github.com/spacetelescope/hstcal/issues/359?

@jtojnar does https://github.com/NixOS/nixpkgs/commit/8b6ad155adce592fc09745999c9ddf120964f4eb seem like a reasonable fix as I don't have the time to dig into the `waf` with `python37` issue?
