From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce isBootstrap for conditionals
Date: Fri, 13 Jul 2018 21:36:30 +0000
Message-ID: <43439.c404960361@nixpkgs.nixlore.dev>
In-Reply-To: <43439@nixpkgs.nixlore.dev>
References: <43439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43439#issuecomment-404960361
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are 2 different cases for bootstrap overrides.

1. Change the current stage to use dependencies from the previous stage for things that can't be built yet.
2. Reduce optional dependencies for things that are enabled by default but not needed for the stdenv.

Do we want the stdenv stages to handle both? The first case is simple since it's a requirement, the second is not but we still want to avoid those to avoid rebuilding dependencies that are never used. The amount of packages the darwin stdenv depends on is significantly larger so it's easier for dependencies to sneak in there.
