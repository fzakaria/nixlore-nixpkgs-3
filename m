From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_7: 7.0.1 -> 7.1.0
Date: Thu, 02 May 2019 00:24:03 +0000
Message-ID: <60068.c488516707@nixpkgs.nixlore.dev>
In-Reply-To: <60068@nixpkgs.nixlore.dev>
References: <60068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60068#issuecomment-488516707
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think I have something! cc @grahamc re:arm builders and Packet-relatedness.
This is a bit of a long-shot but here we go...

* Looks like the builder is a [Packet C2 Large Arm](https://www.packet.com/cloud/servers/c2-large-arm/)
* According to the specs on that page, it's running an Ampere eMAG.
* Awesomely, Ampere [has this page on this model and their upstreaming support for it](https://developer.amperecomputing.com/ampere-and-perf-event-counters/)
  * Needs 4.19, or patches?

... do we know what kernel we're running on these? ^_^

EDIT: last successful build was on a different type machine, which is promising! Builder was `packet-t2a5-qc-centriq-1`. ( https://hydra.nixos.org/build/92610201#tabs-buildsteps )
