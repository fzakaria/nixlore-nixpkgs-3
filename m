From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for fail-safe rollback feature
Date: Tue, 06 Aug 2019 15:22:05 +0000
Message-ID: <65477.c518717685@nixpkgs.nixlore.dev>
In-Reply-To: <65477@nixpkgs.nixlore.dev>
References: <65477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65477#issuecomment-518717685
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Yeah, I wrote that a while ago. One of the main benefits is that the condition of whether a switch was "good" is made by humans. A human has to tell the system that the upgrade was successful, otherwise it will automatically rollback after 20 minutes. This has saved us from being locked out of our systems quite a few times.

Some serious downsides to our system have prevented us from releasing it properly:
- Specific to our systems, requires some effort to migrate code to a more generic implementation
- It depends on nixos switch version numbers, which sometimes go funny ways when you're going back and forth between versions
- Rollback is done with `nixos-rebuild switch --rollback`. It would be more stable to switch using `nixos-rebuild test` and just reboot after 20 minutes, since switching configurations puts the device in a state "between" configurations. By that I mean services that aren't restarted, and a very specific Hetzner issue where switching would just kill the network under some circumstances. We had had that problem for quite a while, but it went away for us. I think @nh2 might still suffer from this problem.
