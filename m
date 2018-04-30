From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 30 Apr 2018 07:42:27 +0000
Message-ID: <39386.c385330928@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385330928
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 It seems to be just a "normal" permission issue. When I mount the partition with fmask=0000,dmask=0000 fwupd works fine now (on a XPS 9370). :) chmod wasn't enough though, so it didn't work when I tried it last.

What is the user the fwupd process is running as? I couldn't find the service file where that is defined and I'm not that familiar with systemd. Or should it run as root? In that case it is strange that it can't write as root has rwx permissions.
