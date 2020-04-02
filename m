From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 02 Apr 2020 19:12:54 +0000
Message-ID: <82920.c608051663@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-608051663
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. I did open an issue on their end as you can see because it seems like this should _ideally_ be fixed upstream, but looking at their bug tracker I can sort of imagine they're a little bit swamped right now…

In the mean time, one thing that might make sense to add support for is authentication for room creation. The method of doing so is documented in the [Jicofo](https://github.com/jitsi/jicofo#secure-domain) repo.

I'm currently trying to set this up by myself (mainly to test) but I think it requires an `mkForce` on `services.prosody.virtualHosts.${cfg.hostName}.extraConfig` which is why I think it might be nice to have it supported in the main module.

No worries if you don't want to do this now, I'll gladly contribute the code myself, I'm just curious what you (and everyone else) think about this.
