From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Sat, 04 Nov 2017 11:27:03 +0000
Message-ID: <31228.c341889579@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-341889579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you are right, it will be broken with non empty `new_rpath`. `patchelf` would be an easy fix but with a no chance for upstreaming. I will look into `chrpath` source code to see how they do it.

Edit: Apparently, meson does [the exact same](https://alioth.debian.org/scm/viewvc.php/trunk/chrpath.c?annotate=171&root=chrpath#l247) thing `chrpath` does. `patchelf` on the other hand does resize the [section](https://github.com/NixOS/patchelf/blob/29c085fd9d3fc972f75b3961905d6b4ecce7eb2b/src/patchelf.cc#L1267).
