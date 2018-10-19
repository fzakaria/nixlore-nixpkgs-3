From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Fri, 19 Oct 2018 12:13:32 +0000
Message-ID: <48122.c431342695@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-431342695
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I talked with Eelco a bit and his main objection was to move the scripts outside of the nixos folder. It's a data locality problem. After NixCon I'll do another attempt where the packages are in pkgs/ but leaving the scripts in the nixos/ folder. And only port the ones that have an actual use-case.
> Hmm… why not a nixos overlay put in the `nixos/` folder and enabled by default on NixOS but pick-able on-demand on other systems? That would sound like it'd also solve all the problems caused by `nixos-*` tools not being packaged, to me

I think that can be achieved by using `(nixos{})` already.
