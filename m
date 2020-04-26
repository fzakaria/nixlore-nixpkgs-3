From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glvnd/libGL stubs/mesa missing GLES3/gl3ext.h
Date: Sun, 26 Apr 2020 16:28:21 +0000
Message-ID: <86057.c619580249@nixpkgs.nixlore.dev>
In-Reply-To: <86057@nixpkgs.nixlore.dev>
References: <86057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86057#issuecomment-619580249
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't built on our configuration since we enable glvnd on Linux [1] for mesa. It appears in libglvnd 1.3.1 though and it looks like our version is outdated [2].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/blob/master/include/meson.build#L25
[2] https://github.com/NVIDIA/libglvnd/search?q=gl3ext&type=Commits
