From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idea: fix problems with openjdk8
Date: Mon, 20 Jun 2016 11:09:24 +0000
Message-ID: <12568.c227113934@nixpkgs.nixlore.dev>
In-Reply-To: <12568@nixpkgs.nixlore.dev>
References: <12568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12568#issuecomment-227113934
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre did you try using `overrideDerivation`? i.e.

```
     pycharmOrcle = lib.overrideDerivation(idea.pycharm-professional) (attrs: {
       jdk = oraclejdk8;
     });
```
