From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: fix errors
Date: Fri, 09 Mar 2018 09:16:11 +0000
Message-ID: <36619.c371757197@nixpkgs.nixlore.dev>
In-Reply-To: <36619@nixpkgs.nixlore.dev>
References: <36619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36619#issuecomment-371757197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36619&attempt_id=6b595ccd-bdd9-43dd-9e51-96e3640411b9)

Partial log (click to expand)
```

./Text/PrettyPrint/Leijen/Test.idr:28:3-35:
   |
28 |   listContents car Nil = pprint car
   |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Text.PrettyPrint.Leijen.Test.listContents is possibly not total due to: Text.PrettyPrint.Leijen.Test.pprint

./Text/PrettyPrint/Leijen.idr:167:9-61:Could not build: Text.PrettyPrint.Leijen.group, flatten is possibly not total due to recursive path Text.PrettyPrint.Leijen.group, flatten --> Text.PrettyPrint.Leijen.group, flatten --> Text.PrettyPrint.Leijen.group, flatten
builder for '/nix/store/73xzfsw253s8y5zcbl0xl6flyv9k9wyj-wl-pprint-2016-09-28.drv' failed with exit code 1
error: build of '/nix/store/73xzfsw253s8y5zcbl0xl6flyv9k9wyj-wl-pprint-2016-09-28.drv' failed
```
