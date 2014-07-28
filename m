From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade docker to 1.1.2 and add docker module
Date: Mon, 28 Jul 2014 19:10:56 +0000
Message-ID: <3391.c50384197@nixpkgs.nixlore.dev>
In-Reply-To: <3391@nixpkgs.nixlore.dev>
References: <3391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3391#issuecomment-50384197
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use types.lines instead of types.str fot extraOptions.

Making it `types.lines` leads to something like this in systemd file:

```
ExecStart=/nix/store/2rzjzxliy6v9406x3zv42gh797bsy0bb-docker-1.1.2/bin/docker --daemon=true --group=docker
--icc=true
```
