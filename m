From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] [backport] chromium: 79.0.3945.88 -> 79.0.3945.117
Date: Mon, 27 Jan 2020 13:22:05 +0000
Message-ID: <78022.c578743432@nixpkgs.nixlore.dev>
In-Reply-To: <78022@nixpkgs.nixlore.dev>
References: <78022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78022#issuecomment-578743432
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: https://github.com/NixOS/nixpkgs/pull/77299 is merged and already in `nixos-unstable` by now.

@flokli should we merge this PR first or directly test https://github.com/NixOS/nixpkgs/pull/78603? And do you know if we have a "standardized" (working) procedure for Chromium backports (e.g. are backports usually fine when they're fine on master or do we have to re-run all/some tests)?

@mebubo just a quick FYI: Please cherry-pick with the `-x` option, if possible, to reference the commit from `master`.

**Update:** The AArch64 build is failing due to the patches but this is already the case without this PR (i.e. no new regression): https://hydra.nixos.org/build/110325603 - I've included the existing fix in https://github.com/NixOS/nixpkgs/pull/78603.
