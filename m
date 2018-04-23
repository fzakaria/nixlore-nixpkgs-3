From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Mon, 23 Apr 2018 18:34:41 +0000
Message-ID: <36437.c383677787@nixpkgs.nixlore.dev>
In-Reply-To: <36437@nixpkgs.nixlore.dev>
References: <36437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36437#issuecomment-383677787
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this fails on aarch64 because its dependency `liblapack` fails which again fails because *its* dependency `atlas` fails.

`liblapack` never ends up in the `fflas-ffpack` build closure and apparently openblas provides lapack. Is there any reason to keep that in buildInpugs @7c6f434c? And should we mark atlas as broken for aarch64?
