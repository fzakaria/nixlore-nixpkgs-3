From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Tue, 20 Oct 2015 12:19:04 +0000
Message-ID: <10496.c149547330@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149547330
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example, inside the fhs-userenv:

```
userenv $ id
uid=1000(bfo) gid=100(users) groups=100(users),65534(nogroup)

userenv $ fakeroot -- id
uid=0(root) gid=0(root) groups=0(root),65534(nogroup),100(users),65534(nogroup)

### all seems well, but:

userenv $ fakeroot -- chown -R 0:0 test-file 
chown: changing ownership of ‘test-file’: Invalid argument
```
