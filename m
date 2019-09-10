From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Tue, 10 Sep 2019 14:06:37 +0000
Message-ID: <68349.c529951781@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-529951781
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also happened to need to modify the docker daemon configuration and figured out a quick way to do it without changing nixpkgs.

```
virtualisation.docker.extraOptions = "--config-file=${pkgs.writeText "daemon.json" (builtins.toJSON { ipv6 = true; })}";
```
