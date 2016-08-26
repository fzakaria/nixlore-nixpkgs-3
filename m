From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfmt: 0.4 -> 0.6
Date: Fri, 26 Aug 2016 12:07:02 +0000
Message-ID: <18009.c242717826@nixpkgs.nixlore.dev>
In-Reply-To: <18009@nixpkgs.nixlore.dev>
References: <18009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18009#issuecomment-242717826
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, for this build you changed the version built but the sha256 of all its dependencies wasn't updated. The error indicates this:

```
output path ‘/nix/store/s8h9dvj6nx84b79rlcaagd21y5arhdfd-rustfmt-0.6-fetch’ has r:sha256
hash  ‘13rrhgzxxx5gwpwvyxw03m5xng9c1xyaycmqpi123ma3ps5822jf’ when 
‘1lbcpvp7xhyl96w7jfd18w6py60nwllr93jna5j33zvnip61cpf5’ was expected
```

`1lbcpvp7xhyl96w7jfd18w6py60nwllr93jna5j33zvnip61cpf5` being the out of date dependency sha. When you fix that, add a comment tagging me and I'll merge this ASAP.
