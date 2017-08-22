From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php package pulls in apache dependency
Date: Tue, 22 Aug 2017 16:42:15 +0000
Message-ID: <28312.c324084067@nixpkgs.nixlore.dev>
In-Reply-To: <28312@nixpkgs.nixlore.dev>
References: <28312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28312#issuecomment-324084067
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only applies to 17.03 and has been resolved on master:

```
λ yolovo nixpkgs → λ git release-17.03 → nix-store --query --requisites $(nix-build -A php) | grep apache
/nix/store/gfpfsmd9izbfg00lhm3cxx8zxh53amf3-apache-httpd-2.4.27
/nix/store/567fkr7ghb98pzwgydn9fn82vw5ll4j9-apache-httpd-2.4.27-dev

λ yolovo nixpkgs → λ git master → nix-store --query --requisites $(nix-build -A php) | grep apache
```

Haven't looked which commit is responsible for that, though.
