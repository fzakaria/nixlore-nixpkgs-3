From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Tue, 01 Jul 2014 06:07:55 +0000
Message-ID: <3125.c47620116@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47620116
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Roger,

It is "failing" to mount the root filesystem because it's
already been mounted by the initramfs (or else you wouldn't
have booted correctly :P). The zfs-mount.service does not
appear to have been written with root-on-ZFS in mind.

Regards, Alexei

On Tue, Jul 1, 2014, at 11:25 AM, Roger Qiu wrote:

  So I ran through your instructions [1]@wizeman, it seems to
  all work. However on bootup I can see that there's an error.

  It asks me to run: systemctl status zfs-mount.service.

  I run it and it gives me this (this is after everything is
  setup and I'm booting off hardisk with a ZFS root):

  [2]screenshot at 11-20-51

  So why is ZFS still failing to mount things? The error
  message is:
nixos zfs [1275]: cannot mount '/': directory is not empty
nixos systemd[1]: zfs-mount.service: main process exited, code=exited, s
tatus=1/FAILURE
nixos systemd[1]: Failed to start Mount ZFS Volumes

  —

Reply to this email directly or [3]view it on GitHub.

References
1. https://github.com/wizeman
2. https://cloud.githubusercontent.com/assets/640797/3438035/4d0f98fc-00be-11e4-89a5-993aad2a75a5.png
3. https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47607386
