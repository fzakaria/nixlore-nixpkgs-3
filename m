From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.4 -> 1.27.5
Date: Mon, 21 Dec 2026 18:42:18 +0000
Message-ID: <599489.c7922761873@nixpkgs.nixlore.dev>
In-Reply-To: <599489@nixpkgs.nixlore.dev>
References: <599489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599489#issuecomment-7922761873
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221184218.ynENRZ6cSB-scJHC5HqHNbDdQMpgEVMugmgoh751jDI@z>

> This is an old PR by security standards, and I don't see it in either `unstable` or `26.11` release channels yet. Are there more PRs that need to be opened etc. to have it land in those channels?

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging on the process involved here. it's already queued up for the relevant channels, and is currently part of https://github.com/NixOS/nixpkgs/pull/601400 which will reach master hopefully in the next day or few, but unfortunately mass-rebuilds like this have to go through the staging branches in order to not place undue load on infra. ideally, this process would be faster than it is, but infra is currently bottlenecked on aarch64-linux compute, and either way, these cycles are large and complex.
