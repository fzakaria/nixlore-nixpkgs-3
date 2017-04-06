From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Check config syntax validity with `nginx -t` in preStart
Date: Thu, 06 Apr 2017 13:12:13 +0000
Message-ID: <24664.c292169742@nixpkgs.nixlore.dev>
In-Reply-To: <24664@nixpkgs.nixlore.dev>
References: <24664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24664#issuecomment-292169742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In ferm, I check that the configuration is valid, even before the update is applied to the system.
However I fear this will not work here, because nginx would try to resolve ips during configuration check:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ferm.nix#L14
