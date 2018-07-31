From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.rlp fails to build
Date: Tue, 31 Jul 2018 12:21:18 +0000
Message-ID: <44224.c409201174@nixpkgs.nixlore.dev>
In-Reply-To: <44224@nixpkgs.nixlore.dev>
References: <44224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44224#issuecomment-409201174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One dependency that also needs to be packaged is `setuptools-markdown`. It will however not be possible to make it work because it requires `pypandoc`, which is incompatible with our version of pandoc.
Therefore, I created https://github.com/msabramo/setuptools-markdown/pull/19, which can be applied as a patch when packaging `setuptools-markdown`.
