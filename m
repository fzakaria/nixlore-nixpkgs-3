From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Tue, 12 Nov 2019 10:42:51 +0000
Message-ID: <73254.c552838364@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-552838364
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed the backports work for me by pointing the URL to the most recent commit in https://github.com/NixOS/nixpkgs/commits/release-19.09:
```diff
-     url = https://github.com/nixos/nixpkgs/archive/2d896998dc9b1b0daeb8a180dc170733f1225678.tar.gz;
-     sha256 = "1vj3bwljkh55si4qjx52zgw7nfy6mnf324xf1l2i5qffxlh7qxb6";
+     url = https://github.com/nixos/nixpkgs/archive/465e405dc9eda8d5f2b88af9e4555fcb4bfc1874.tar.gz;
+     sha256 = "096crqig0srjq8q6z7655yb46jmjj4zvjn0x1brwls7ibg8vv3gc";
```
Would it make sense to have a test that would try to run `pipenv install <something>` after the build is completed so we catch a potential future regression like this one? I can give it a stab.
