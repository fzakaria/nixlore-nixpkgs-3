From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: add support for selecting the package / introduce latest variant
Date: Tue, 03 Apr 2018 08:02:42 +0000
Message-ID: <38363.c378163517@nixpkgs.nixlore.dev>
In-Reply-To: <38363@nixpkgs.nixlore.dev>
References: <38363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38363#issuecomment-378163517
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also do not think this is generally a good idea: Home Assistant has quite a lot of dependencies, which also would need to be kept up to date. Therefore, I suggest people who want to use the latest version can just add a channel and do:
```
unstable = import <nixos-unstable> { };
services.home-assistant.package = unstable.home-assistant;
```
