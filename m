From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 17 Oct 2017 16:26:03 +0000
Message-ID: <30484.c337287462@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-337287462
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Thanks! Regarding

> Right now, binutils itself is built the same as before

we would want to have binutils use the separate libraries, because otherwise we end up duplicating them. Which could lead to confusion if (say) both binutils and libbfd are in the build inputs.
