From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Fri, 11 Aug 2017 13:14:28 +0000
Message-ID: <28057.c321808887@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-321808887
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breakage is *not* because `set -u` though. It's all "argument list too long" from some unrelated bug I introduced in PR.

@edolstra, I agree that bash unavoidably shitty, and `set -u` in only some places is quite half-assed. I'm doing less for elegence than simply because without it, https://github.com/NixOS/nixpkgs/pull/26805 is *much* harder to develop—any more `set -u` would take too long to land, and any more would take too long to land / break too much this close to the release (rich coming from me, I know).

Would people reconsider if I can get rid of those failures without changing packages?
