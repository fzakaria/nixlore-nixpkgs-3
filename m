From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/beam package improvements
Date: Wed, 15 Jun 2016 14:34:47 +0000
Message-ID: <16122.c226206480@nixpkgs.nixlore.dev>
In-Reply-To: <16122@nixpkgs.nixlore.dev>
References: <16122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16122#issuecomment-226206480
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 

`ejabberd` seems to be failing because the hash to one of its deps has changed. A dep not managed by these beam packages. Its rebuilding because it does depend on elixir which we made a small change to. I could go and 'fix' the hash, but i am not the maintainer of ejabberd and have no idea what the expected behavior is. 

What is the usual way to resolve this problem?

```
output path ‘/nix/store/5hyiq0gm437day6dfb8dbdknbwd7ysg3-ejabberd-deps-16.04’ has r:sha256 hash ‘1iphn0p6gq79arsfr3dgjyypfvk0w8dvmwv9i7kxdzp0c61j8wcy’ when ‘0jrxd3v6p35wjrpw0jbb6m8nrm2lffhfgdcqmzcvsvjzji7nlkzx’ 
was expected

```
