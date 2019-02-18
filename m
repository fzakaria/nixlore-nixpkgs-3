From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clmagma: init at 1.3
Date: Mon, 18 Feb 2019 07:57:27 +0000
Message-ID: <54967.c464624477@nixpkgs.nixlore.dev>
In-Reply-To: <54967@nixpkgs.nixlore.dev>
References: <54967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54967#issuecomment-464624477
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Yes, `clblas` is broken on my machine too. It has some issues with the test suite and I have just disabled them in order to compile `clmagma`. I'm not sure I have time to debug `clblas` for now (that's why I didn't include it in the PR at all), but adding `"-DBUILD_TEST=OFF"` to the `clblas`'s `cmakeFlags` is enough to test that `clmagma` builds properly.
