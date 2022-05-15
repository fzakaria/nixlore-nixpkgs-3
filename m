From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 10:50:35 +0000
Message-ID: <72970.c1126907453@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126907453
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>/dev/md127p1

I'm not sure bcachefs supports another RAID(?) device in this string to
begin with.
What is this device?

On Sat, May 14, 2022, 11:42 PM Tyler Slabinski ***@***.***>
wrote:

> Oddly I am actually still running into the original issue even on
> unstable. If I add the following:
>
>     fileSystems."/data" = {
>       device = "/dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1";
>       fsType = "bcachefs";
>     };
>
> Then systemd times out with Timed out waiting for device
> /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1 and then fails to boot.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126858416>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AWNC7ISTPRK42GP36FN7XW3VKB6DZANCNFSM4JKEJPRQ>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
