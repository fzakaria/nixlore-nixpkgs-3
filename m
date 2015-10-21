From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Wed, 21 Oct 2015 08:50:01 +0000
Message-ID: <10496.c149824656@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149824656
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice -- you don't even have to use `fakeroot`:

```
 test_dir  unshare -U -m chown 0:0 test_file
chown: changing ownership of ‘test_file’: Invalid argument
 test_dir  chown 0:0 test_file 
chown: changing ownership of ‘test_file’: Operation not permitted
 test_dir  
```
