From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Thu, 06 Sep 2018 14:17:56 +0000
Message-ID: <45717.c419110334@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-419110334
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK in #46059 #46146 I deprecated top-level `buildPlatform`, `hostPlatform`, and `targetPlatform`, since they are newer, part of the cross experiment, and of my own creation. With the previous creation of the `configureFlags` PR, that just leaves `stdenv.system` and  `system` in this PR.

@edolstra and @dezgeg Say we just deprecate top-level `system`, which is now the first commit (80519362636c7ac08d3f3344ec6c62149bd248e5). This keeps what you both see as the benefits of 1) not thinking about cross 2) good host platform default 3) it's quite old. @dezgeg this is also in keeping with promoting `stdenv.*Platform` as the better option: let information about the stdenv come from stdenv. @edolstra you have previously expressed an interest in keeping non-derivations (or even non "packages"; things that people might want to `nix run`) out of the top level. This is also in keeping of that.

If that sounds alright, I'll make that a separate PR.
