From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Wed, 19 Feb 2020 08:35:42 +0000
Message-ID: <67792.c588099358@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-588099358
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has changed in the 19.09 SD image - previous versions had partition 1 mounted at `/boot`, and partition 2 mounted at `/`, whereas the new SD image has a by default unmounted partition 1, and all of the boot files in `/boot` as a normal folder on partition 2. This change was made in #62462

`config.txt` was (and it seems still is) written into `/boot`, the problem is if you have built the system after 19.09 this is just the `/boot` folder on partition 2, which the raspberry pi firmware doesn't read. All of my systems had previously been based on 18.09, with updates bringing them up to 19.09 but now that I am running a freshly installed system I am seeing this issue too.

There is a proposed fix I haven't had time to review in #67902, at first glance it looks incomplete. I will try and investigate this issue and proposed fix.
