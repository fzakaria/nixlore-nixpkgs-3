From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Thu, 03 Dec 2026 01:04:34 +0000
Message-ID: <60396.c7363921254@nixpkgs.nixlore.dev>
In-Reply-To: <60396@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#issuecomment-7363921254
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be closed as superseded? 3125ab3afea1 (20.03) makes `findFiles` return early via `hasPathsToLink`/`isInPathsToLink` before the collision check; on master, two packages with different `libexec/rmt` build fine with `pathsToLink = [ "/bin" ]` and collide only with `[ "/" ]` or `[ "/libexec" ]`. Thanks!
