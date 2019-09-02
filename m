From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 17:59:14 +0000
Message-ID: <67893.c527215427@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527215427
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My problem is specifically with CUDA: addOpenGLRunpath is a burden to use for all CUDA applications

Please note that for big applications, setting `LD_LIBRARY_PATH` in a wrapper (which in many cases already exists) is a simpler approach than patchelf.
