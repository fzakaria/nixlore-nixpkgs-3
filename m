From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bin bash cleanup
Date: Sun, 02 Oct 2016 11:27:24 +0000
Message-ID: <19125.c250966627@nixpkgs.nixlore.dev>
In-Reply-To: <19125@nixpkgs.nixlore.dev>
References: <19125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19125#issuecomment-250966627
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion: use `stdenv.shell` instead of passing in `bash` everywhere. For files that are to be processed by `substituteAll`,just use `@shell@`.

Also consider that stuff that ends up in `$out` will most likely be subject to shebang patching, though I suppose it doesn't hurt to be explicit.
