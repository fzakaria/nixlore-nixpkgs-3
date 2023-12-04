From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 04 Dec 2023 03:02:41 +0000
Message-ID: <9415.c1837764407@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1837764407
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NovaViper that is because `libGL.so` is a vendor-neutral dispatch library. It has no specific GPU hardware code in it. It is just another library like all the others. No special treatment required. You can read more about that [here](https://github.com/NVIDIA/libglvnd).

What does have the special code are the `libGLX_<vendor>.so` and `libEGL_<vedor>.so` backend files that the generic `libGL.so` loads. You will find these under your `/run/opengl-driver*` directories.
