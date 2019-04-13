From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clp: 1.16.11 -> 1.17.0
Date: Sat, 13 Apr 2019 22:43:02 +0000
Message-ID: <56615.c482895626@nixpkgs.nixlore.dev>
In-Reply-To: <56615@nixpkgs.nixlore.dev>
References: <56615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56615#issuecomment-482895626
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on ARM fails because it can't find `<immintrin.h>`, which is Intel specific. There are no conditionals in the source that could turn it off.
