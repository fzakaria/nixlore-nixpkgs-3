From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Numerical computing overhaul
Date: Tue, 09 Jun 2015 11:38:13 +0000
Message-ID: <8182.c110327440@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182#issuecomment-110327440
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas Thanks for the report! I have disabled OpenMP on Darwin now. It is still enabled by default on other platforms because if another package links to OpenBLAS and uses OpenMP, it will segfault otherwise. That shouldn't be an issue on Darwin, though, because nothing can use OpenMP.
