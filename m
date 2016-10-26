From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 13:34:47 +0000
Message-ID: <19859.c256348903@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256348903
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! This is because we have `libiconv` in buildInputs, which on linux is an alias for `glibc`. There used to be an easy solution for this, but I signed off on its removal :open_mouth: https://github.com/NixOS/nixpkgs/pull/6166. The short-term solution is to not include `libiconv` in build inputs on linux, will open an issue for the long term solution.
