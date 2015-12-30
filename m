From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Wed, 30 Dec 2015 10:29:02 +0000
Message-ID: <11762.c167974236@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-167974236
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've patched `ghc` to avoid using response files. If it does, however, then the compiler won't work anymore, clearly because our wrapper doesn't cope with response files correctly. The symptom we observe is that `glibc` libraries like `rt` are linked without getting their "rpath" hard-coded. The resulting binaries will then fail at run-time.
