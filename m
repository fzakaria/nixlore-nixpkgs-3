From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Fri, 03 May 2019 21:17:38 +0000
Message-ID: <10183.c489242752@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-489242752
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @alyssais ! Tried all possible combination, even reinstalled the whole system and started from a clean config, but in the end it was @davidak's [`extraHosts` workaround](https://github.com/davidak/nixos-config/blob/d1fcef16470c567245fcb480c55f980b59bfc208/binary/configuration.nix#L32-L35) that worked for me [from his comment to #1248](https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-233192217). Others have mentioned this as well, but his config has a line for `::1` and that seems to be crucial, no clue why.
