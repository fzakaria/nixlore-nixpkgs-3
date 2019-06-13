From: "LasseBlaauwbroek" <LasseBlaauwbroek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ddclient extraConfig variable
Date: Thu, 13 Jun 2019 15:34:09 +0000
Message-ID: <39092.c501755229@nixpkgs.nixlore.dev>
In-Reply-To: <39092@nixpkgs.nixlore.dev>
References: <39092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39092#issuecomment-501755229
X-GitHub-Login: LasseBlaauwbroek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but the lines
```
    ${lib.concatStringsSep "," cfg.domains}
    ${cfg.extraConfig}
```
still need to be exchanged. Because the domains are still expected to go below anything else.
