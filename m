From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suil: 0.10.0 -> 0.10.6
Date: Wed, 24 Jul 2019 11:24:33 +0000
Message-ID: <65153.c514592641@nixpkgs.nixlore.dev>
In-Reply-To: <65153@nixpkgs.nixlore.dev>
References: <65153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65153#issuecomment-514592641
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review reveals that this breaks `ingen`:
```
builder for '/nix/store/cvlbvwvnpljsgcgaw2js6p6vcin9vs02-ingen-unstable-2017-07-22.drv' failed with exit code 1; last 10 log lines:
  Build failed
   -> task in 'libingen_client' failed (exit status 1): 
  	{task 140737335887312: cxx PluginModel.cpp -> PluginModel.cpp.1.o}
[...]
```
