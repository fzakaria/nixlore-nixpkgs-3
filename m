From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Mon, 10 Aug 2015 16:13:33 +0000
Message-ID: <9186.c129513494@nixpkgs.nixlore.dev>
In-Reply-To: <9186@nixpkgs.nixlore.dev>
References: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186#issuecomment-129513494
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's an intentional impurity. The wrapper could hardcode it to the value NixOS normally sets, so you wouldn't be able to override it.

Thinking of this, we might just get rid of it, i.e. rewrite `${mesa_noglu}` in RPATH to `/run/opengl-driver*`. That might also typically remove the actual runtime dependency on libGL (which is unused normally and subsumed by the NixOS one).
