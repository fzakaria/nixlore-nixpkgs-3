From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 16 Apr 2020 12:51:41 +0000
Message-ID: <84522.c614633012@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-614633012
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To punish me for suggesting we wouldn't need to worry about backports, there's currently no upstream linux-hardened patch for all the kernel versions in master. Rebased, removed the bunk graphene-hardened-malloc update, made the update script handle backported patches better and print a note how to do it; let's see if this builds. (Using a linux-hardened release for an older kernel patch version automatically would be possible, but the version logic would be finicky and it feels a bit weird automating an update that might not work properly.)

@GrahamcOfBorg test hardened latestKernel.hardened

cc @joachifm; happy to re-add the kernel command-line/sysctl switches to the profile if you'd prefer, but see https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-611775430 for some reasons I think it's probably not the best decision.
