From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Abort execution on first failing hook in `runHook`
Date: Tue, 22 Dec 2026 08:03:37 +0000
Message-ID: <605900.c7942485791@nixpkgs.nixlore.dev>
In-Reply-To: <605900@nixpkgs.nixlore.dev>
References: <605900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605900#issuecomment-7942485791
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to keep the current behavior where `runHook` will always exit with a 0 code, regardless of whether a hook failed. I assumed this would be least intrusive to the entirety of `nixpkgs`. If you like, I can also make it mirror the current behavior of `runOneHook` and exit with the code of the failing hook instead. Just let me know.
