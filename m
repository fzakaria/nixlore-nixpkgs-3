From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Wed, 08 May 2019 03:01:07 +0000
Message-ID: <61098.c490328612@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#issuecomment-490328612
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Madness, all madness! :laughing: .

This all seems like we've made things a bit of a mess? I apologize for any misunderstanding, but here's what it looks like:

* wtf @ making everyone wait for network because other folks can't be bothered to use network-online.target if they need connectivity before running.  (is this an accurate summary of the situation?)
* Not having network disappear out from user services.. seems like the right/appropriate behavior. Please don't casually change that? Is the alternative ordering "remove network interfaces, THEN try to stop user services"?? Because if that's correct that seems rather hostile and likely problematic.  At that point we might as well just make step one "cut power to the entire rack" and only afterwards signal user services... ;).
* I don't understand why "waiting for dhcpcd to fork" is somehow a significant delay (but apparently it is, and I'm sure it has reasons that make sense <3), but reading our thread on the issue it appears what happened was someone said "my cloud-init use case would be improved as a result of this change" so the change was made but as a result (unexpectedly) a number of users report giant delays in day-to-day use of their actual machine.
This does not seem like we made the right trade-off here, right? Ideally all use cases can be accommodated but I must say.... "why does your laptop take 30 seconds to boot, with a black screen with no indication of progress" => "because someone wanted to use cloud-init and apparently that means we have to intentionally degrade things for all" --- not at all hating on cloud-init but it seems poorly motivated.  More importantly, IMO, there seems no technical justification for imposing this "cost" across all users-- other solutions or even just adding an option?

I suppose I'm inclined to say we just revert the other change and.... add a dependency on network-online,target from cloud-init? (err surely it's not that simple? sorry)

-----

Thanks for working on this, hopefully we can get this sorted soon.  See also #60954 , I'm working on related issues as well.
