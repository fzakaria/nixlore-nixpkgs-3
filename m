From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Mon, 16 Feb 2015 19:43:06 +0000
Message-ID: <6367.c74562115@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-74562115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The drivers are split into another output because of heavy dependencies (mainly LLVM). They aren't needed for most stuff linking against libGL, which is the main use for mesa during builds. Therefore, the drivers even aren't present in $(libdir).

Moreover, we separate the driver choice to NixOS, so we use the impure `/run/opengl-driver*` links (that's mainly to support easy switching to other implementations, e.g. nvidia).
