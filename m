From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Mon, 23 Sep 2019 11:29:09 +0000
Message-ID: <54525.c534059542@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-534059542
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wrapper hook is designed only to pick up host dependencies

That doesn't prevent capturing `-dev` outputs, right?

Anyway, a short-term fix might be:
* Filter out `*-dev`.
* Be more selective than including every store path that has a `/share` subdirectory, but instead check for the actual paths that the app requires (e.g. `/share/applications` or `/share/mime`).

> how can we detect during the build what packages are in the runtime closure?

Probably looking at the RPATH (`patchelf --print-rpath`) is a decent approximation.
