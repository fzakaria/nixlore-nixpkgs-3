From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Sat, 26 Dec 2026 09:05:27 +0000
Message-ID: <607452.c8089312014@nixpkgs.nixlore.dev>
In-Reply-To: <607452@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#issuecomment-8089312014
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a problem with pnpm and darwin system. The pnpm upstream fixed this error. However, on nixpkgs there were problems with pnpm updates (#583739). The patch itself could be applied. It will allow to build n8n, but after that it failed to run with `Cannot find module 'zod'`. I faced that problem in the PR #583675
To be hones, on the update up to 3.6.8 I got errors on nixpkgs-review. Not sure if they somehow connected or not

I like the idea of update n8n in the same major version for the backport. It will allow to fix existing vulnerabilities.

Maybe, to update we need some workarounds
