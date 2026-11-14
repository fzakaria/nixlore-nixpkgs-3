From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 05:49:31 +0000
Message-ID: <587965.c6872643655@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#issuecomment-6872643655
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114054931.zhqKVBlVi0pC9A5rcVUPoUFLvHrQ32KcdaCBWh9oK9c@z>

I strongly dislike this. Just rewriting all the dynamic loader paths does not actually make anything relocatable, and given you still need root to set up the binfmt handler in the first place, enabling userns gets you much of the same results with significantly less complexity.
