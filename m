From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Fri, 20 Dec 2019 00:10:47 +0000
Message-ID: <75798.c567732252@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#issuecomment-567732252
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I wasn't able to remove the python restriction. The actual culprit is openblas, which currently does not build with the `static` option due the `omp.h` not being found.
That file exists in regular gcc outputs but not in the `musl-stage-final` one.
