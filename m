From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 16 Sep 2017 12:38:39 +0000
Message-ID: <9415.c329966032@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-329966032
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm now convinced that the only solution to fix this issue permanently and in robust way is a patch in the dynamic-loader. When the dynamic loader looks for `libGL.so`, instead of following the `rpath` of the current executable, it will follows the rules of the current operating system (using their dynamic loader settings) and will do this recursively.
