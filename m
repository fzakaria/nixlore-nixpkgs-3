From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 16:19:16 +0000
Message-ID: <67893.c527197724@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527197724
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan This is similar to OpenGL drivers before libglvnd became a thing, we used `LD_LIBRARY_PATH` instead of patching all OpenGL software.

I'm not sure if we want to start using `addOpenGLRunpath` now but that's a (different) architectural decision. Personally I think `LD_LIBRARY_PATH` is less error-prone as it's very simple to accidentally link to `nvidia_x11` instead of using `addOpenGLRunpath` in a package, and this is wrong and breaks when packages come from different version of nixpkgs.
