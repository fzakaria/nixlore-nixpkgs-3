From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Wed, 21 Oct 2015 08:32:44 +0000
Message-ID: <10496.c149817349@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149817349
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also use unshare(1) for quick testing (makes it easier to discuss with non-Nix'ers):

```
$ touch test-file
$ ls -ln test-file
-rw-r--r-- 1 1000 100 0 okt.  21 10:12 test-file
$ fakeroot -- chown 0:0 test-file                             ### WORKS
$ unshare -U -m fakeroot -- chown 0:0 test-file               ### FAILS
chown: changing ownership of ‘test-file’: Invalid argument
$ unshare -U -m --map-root-user fakeroot -- chown 0:0 test-file    ### WORKS
```
