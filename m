From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 20:15:43 +0000
Message-ID: <31228.c342945570@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-342945570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does not the compiler/linker produce the correct rpath in the first place? It looks like it tries – the libraries are `lib/deja-dup/lib{deja,widgets}.so` and the produced rpath contains `$ORIGIN/../libdeja:$ORIGIN/widgets`. Why does not it produce `$ORIGIN/../lib/deja-dup`?
