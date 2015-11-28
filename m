From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Sat, 28 Nov 2015 11:54:07 +0000
Message-ID: <11094.c160285792@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-160285792
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat So we should introduce yet another magic attribute and not fix this? I’m not very sold on that idea. 

Relying on the short-circuiting, partly magic abilities of `throw` (C++ code can skip errors) instead of doing it the right way (calculating reverse dependencies) at the very core of nixpkgs seems like a bad call.
