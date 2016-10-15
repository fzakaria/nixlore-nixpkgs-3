From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Sat, 15 Oct 2016 00:09:02 +0000
Message-ID: <19561.c253947809@nixpkgs.nixlore.dev>
In-Reply-To: <19561@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#issuecomment-253947809
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 thanks for the fix.

For some days I have been reading about [`patchelf`](https://nixos.org/patchelf.html), as I knew the error message is related to the run-time path set in binaries. But I was not sure how to fix it.

In particular the article [http://sandervanderburg.blogspot.com.br/2015/10/deploying-prebuilt-binary-software-with.html](http://sandervanderburg.blogspot.com.br/2015/10/deploying-prebuilt-binary-software-with.html) has been helpful.

Now that I better understand it, I found a simpler fix by putting `-DCMAKE_INSTALL_LIBDIR=lib` into `cmakeFlags`.
