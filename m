From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.talloc fails to build on aarch64
Date: Sat, 20 Jun 2020 21:58:39 +0000
Message-ID: <63043.c647049861@nixpkgs.nixlore.dev>
In-Reply-To: <63043@nixpkgs.nixlore.dev>
References: <63043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63043#issuecomment-647049861
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my understanding of the problem so far is that because python is in nativeBuildInputs, it gets the native/build version of python. When it checks whether pyembed works, it calls the native python-config binary to get include paths, linker flags and so on. As a result, it then tries to build a binary using the cross toolchain, while including native headers, which fails because some type, `LONG_BIT` isn't the same width. (Is it possible that some build+host platforms happen to have enough matching types to pass this assertion?)

If we move python to buildInputs, it fails even earlier, as it can't find python in the path. Assuming it could find the host python and python-config, there is no guarantee that it will be able to execute them on the build machine to get the correct flags. This leads me to believe that you can't just "trick it" into getting the pyembed flags for the host platform: either waf or python-config needs to know we're cross compiling, and where the host python is. From the logs, it looks like waf is being passed `--cross-compile`.

A workaround is to add `--disable-python` to `wafConfigureFlags` when cross compiling.
