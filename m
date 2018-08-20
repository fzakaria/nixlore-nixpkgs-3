From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Mon, 20 Aug 2018 15:12:33 +0000
Message-ID: <44340.c414352421@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#issuecomment-414352421
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I've tried to play around but it's difficult to debug as I can't get into a shell in the running VM. All I can see is the output of `startAll` etc. I managed to see that elasticsearch does start eventually however it take a long long time for some reason. Then logstash is failing, with `"TypeError('Invalid argument: family must be 4 or 6');"`. Also `cat /tmp/logstash.out` never appears.

Have you managed to run these tests successfully? I am trying to run these on a NixOS machine on AWS with the image `NixOS x86_64-linux 18.03.132946.1caae7247b8 (hvm-ebs)` as a `t2.xlarge` instance.

I think the test maintainers need to look at this, does this need to prevent my PR? I'm happy to add a test but the existing test needs to be fixed first and at the moment that is beyond me.
