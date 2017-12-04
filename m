From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Enable parallel building for CMake based projects by default
Date: Mon, 04 Dec 2017 14:59:39 +0000
Message-ID: <32271.c348986892@nixpkgs.nixlore.dev>
In-Reply-To: <32271@nixpkgs.nixlore.dev>
References: <32271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32271#issuecomment-348986892
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is funny: my attempt to disable parallel building of Totem failed because Ninja enables it unless explicitly disabled. All packages using Ninja have always been building in parallel, and those without `enableParallelBuilding = true` were also not limited by the load average. I am going to fix this here as if Ninja was another build system, with parallel building being enabled by default: this is safe precisely because it has been the default all along.
