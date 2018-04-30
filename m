From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 30 Apr 2018 14:10:38 +0000
Message-ID: <39386.c385409438@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385409438
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread:

> What is the user the fwupd process is running as? I couldn't find the service file where that is defined and I'm not that familiar with systemd. Or should it run as root? In that case it is strange that it can't write as root has rwx permissions.

fwupd daemon should be running as root.  Can you please check your `/etc/fstab` for odd mount options that would prevent the ESP from being mounted normally?  Are you setting umask/dmask/fmask in an odd way by default?

> The EFI files need manual installation, i.e. copying from the fwupdate package. Would it be a good idea to handle those by services.fwupd as well, maybe as a separate option?

the EFI files are supposed to be installed by the "fwupdate" package today at package install  time.  Not sure if NixOS is separating those from fwupd or not.  Keep in mind there is an issue filed upstream about having automatic management of those assets but it's waiting for someone to help with (Feel free if you would like to volunteer) https://github.com/rhboot/fwupdate/issues/97 .  It only affects distros that choose not to install to the ESP at package install time.

> After installing those files nixos-rebuild switch fails with < snip >
> Any idea how to 'ignore' those paths? Or do we need to adjust the systemd-boot-builder.py script?

Not sure on that. Maybe @jtojnar can comment.
