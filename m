From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Fri, 11 Oct 2019 01:57:32 +0000
Message-ID: <69360.c540866997@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-540866997
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @arianvp, the commands requested are included in the zip file: [2019-10-10-packet-bonding-testing.zip](https://github.com/NixOS/nixpkgs/files/3714812/2019-10-10-packet-bonding-testing.zip)

First, I ran the commands when the machine did not have the problem commit and the bonded network was behaving as expected (no arp issue).  Then I applied the problem commit as illustrated previously in the asciinema video, rebooted, verified the network arp problem was back, and then ran the commands again.

I've seen the issue on both c2.medium.x86 and c1.small.x86 servers in EWR1 and AMS1 and have not tested other types or regions beyond that, but the problem is consistent and easily reproducible in my experience.  When spinning up a c2.medium.x86, you may run into a separate occasional random failure during provisioning where a block device that gets formatted for booting ends up being unexpectedly renamed on the next reboot and the boot device label is then no longer found so the provisioning fails.  The c1.small.x86 provisioning doesn't have this extra issue and it provisions and boots a little faster, so you may want to try and replicate with.  I just tried a c1.small.x86 provision at the tip of nixpkgs master (18faa091c6ce6eb78cdb0d4a9399aa835ff2d9f1) and confirmed the issue is still there.  Thanks!
