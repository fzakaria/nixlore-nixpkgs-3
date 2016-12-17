From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS stage-2 fails cryptically when invoked with /proc but without /run
Date: Sat, 17 Dec 2016 12:44:54 +0000
Message-ID: <21224.c267760889@nixpkgs.nixlore.dev>
In-Reply-To: <21224@nixpkgs.nixlore.dev>
References: <21224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21224#issuecomment-267760889
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see; thank you for explanation! I'm not against checking each mount if there is a use case for that; however, I don't have time to tackle it right now. Do you want to do it by yourself? You'll need to remove `/proc` check in `nixos/modules/system/stage-2-init.sh` and change `specialMount()` so that each `mount` is wrapped with `if mountpoint` -- are you interested?
