From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: fix errors
Date: Fri, 09 Mar 2018 09:15:05 +0000
Message-ID: <36619.c371756948@nixpkgs.nixlore.dev>
In-Reply-To: <36619@nixpkgs.nixlore.dev>
References: <36619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36619#issuecomment-371756948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36619&attempt_id=1cd282bc-6630-4753-b7aa-219d859a0ceb)

Partial log (click to expand)
```

./Text/PrettyPrint/Leijen/Test.idr:28:3-35:
   |
28 |   listContents car Nil = pprint car
   |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Text.PrettyPrint.Leijen.Test.listContents is possibly not total due to: Text.PrettyPrint.Leijen.Test.pprint

./Text/PrettyPrint/Leijen.idr:167:9-61:Could not build: Text.PrettyPrint.Leijen.group, flatten is possibly not total due to recursive path Text.PrettyPrint.Leijen.group, flatten --> Text.PrettyPrint.Leijen.group, flatten --> Text.PrettyPrint.Leijen.group, flatten
builder for ‘/nix/store/4dqsslikvsh2aisza4wk66zqxz4qfx6z-wl-pprint-2016-09-28.drv’ failed with exit code 1
error: build of ‘/nix/store/4dqsslikvsh2aisza4wk66zqxz4qfx6z-wl-pprint-2016-09-28.drv’ failed
```
