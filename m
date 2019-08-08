From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-cli: 0.10.17 -> 2.0.27
Date: Thu, 08 Aug 2019 23:24:07 +0000
Message-ID: <36528.c519722134@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528#issuecomment-519722134
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the azure-{,mgmt}-* packages have been added by #60435 (rotting a huge portion of this PR)

recently, the azure-cli consolidated/flattened a lot of their `azure-cli-*` namespace packages into the azure-cli package https://github.com/Azure/azure-cli/pull/9590

Also, the azure-cli is meant to be a "flexible" interactive tool, in which the surface API isn't stable at all. See https://docs.microsoft.com/en-us/cli/azure/release-notes-azure-cli?view=azure-cli-latest for "removed" or "BREAKING CHANGE" entries. (So this would be very hard to maintain, as the dependency graph is also very dynamic between, or overly constrained on certain packages see [setup.py](https://github.com/Azure/azure-cli/blob/63ea6eefc1d39a93a9c1d35219df9dec954ceafc/src/azure-cli/setup.py#L55)

At the very least, I would recommend closing this ticket @FRidh
