From: "alexey-milovidov" <alexey-milovidov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: enable for darwin
Date: Sat, 17 Aug 2019 23:18:46 +0000
Message-ID: <62843.c522277602@nixpkgs.nixlore.dev>
In-Reply-To: <62843@nixpkgs.nixlore.dev>
References: <62843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62843#issuecomment-522277602
X-GitHub-Login: alexey-milovidov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue is that it wants to be built with gcc (specifically gcc8) rather than clang

We support both gcc and clang, but clang generates slightly less efficient code according to our performance test and we use gcc for production builds.

PS. Our production releases has migrated to gcc-9.
