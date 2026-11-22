From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tracy: 0.13.1 -> {0.14.1, 0.15.1}
Date: Sun, 22 Nov 2026 03:53:09 +0000
Message-ID: <590887.c7073844897@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887#issuecomment-7073844897
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122035309.f08ykUTc2SplywMotMRfWKNXR7_IoZUTi_U_qJSI7QU@z>

Thanks for the feedback. I made the following changes

- replaced `manual.cmake` with the suggested two lines
- added dependency tables for 0.14.x and 0.15.x
- added @davidkern to the maintainers list
- enabled `__structuredAttrs` and `strictDeps`, and changed the build scripts accordingly
- removed some unused dependencies (`fetchFromGitLab`, `fetchurl`, `callPackage`)

For this PR I did not:
- make a decision on which packages to drop
- change the rule on how many versions to keep
- change the `usearch` package to include the usearch header files... 😅
