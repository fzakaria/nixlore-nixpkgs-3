From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.chrootenv: add file command
Date: Tue, 18 Feb 2020 08:07:19 +0000
Message-ID: <80320.c587331805@nixpkgs.nixlore.dev>
In-Reply-To: <80320@nixpkgs.nixlore.dev>
References: <80320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80320#issuecomment-587331805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zenity was adding around 20MB, where as file was only adding 6. The file command was the one which was being spammed 10's of times.

```
# steamon master
$ nix path-info -S ./result
/nix/store/4bdzl1ccxx3zpfgj1940s30y0biaa8yf-steam	 2213163920
# file + zenity
$ nix path-info -S ./result
/nix/store/jl0l978dwza68j60k4q0xy4v6wq08ly1-steam	 2230741224
# file only
$ nix path-info -S ./result
/nix/store/cq6ckaw6qkfmvmiax60x7hzyfvlnfp8g-steam	 2219241680
```
