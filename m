From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow 1.9.0: libforestprotos.so: cannot open shared object file
Date: Fri, 21 Sep 2018 09:49:37 +0000
Message-ID: <46841.c423478277@nixpkgs.nixlore.dev>
In-Reply-To: <46841@nixpkgs.nixlore.dev>
References: <46841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46841#issuecomment-423478277
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp thank you for the help.
I have added `contrib/tensor_forest` to the rpath and it is working https://github.com/NixOS/nixpkgs/compare/master...baracoder:tf-fix-contrib

Would you add it to your pull request for tensorflow 1.10.1 or should it be a different pull request?

I have checked for any other missing libraries with
```
find /nix/store/pns825s1pbqkihavqi6cmclhb6mv64xn-python3.6-tensorflow-1.9.0/ -iname '*.so*' -exec bash -c 'echo {} ; ldd {}' \;|grep -C 6 'not found'
```
There is `libnvinfer.so.4` missing, it is nowhere on my system, but I don't know what the effect of it is.
