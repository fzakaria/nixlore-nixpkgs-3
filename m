From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 19:59:15 +0000
Message-ID: <27657.c318165152@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318165152
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the last change, if there are both `/tmp/liba.so` and `/nix/store/xxx/lib/liba.so` and the linker is invoked as `ld -L/tmp -L/nix/store/xxx/lib -la`, it will no longer add `/nix/store/xxx/lib` to rpath. Should it?
