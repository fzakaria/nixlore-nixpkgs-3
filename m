From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jquery-ui: patch CVE-2016-7103.
Date: Sat, 14 Mar 2020 05:42:08 +0000
Message-ID: <82475.c599014991@nixpkgs.nixlore.dev>
In-Reply-To: <82475@nixpkgs.nixlore.dev>
References: <82475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82475#issuecomment-599014991
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this PR is very broken, sorry. The patch is for the "exploded" source code, but we pull in the minified release build for this derivation.

I didn't find an obvious easy way to build jquery 1.11.4 from source. The simpler options are going to be either ignore this CVE (it's only in the nixos test framework and hard to trigger), or upgrade this derivation to jquery 1.12 (which has some incompatibilities, so I would have to go through the closure and check for problems).

I'll close this PR in the meantime to figure out the next steps.
