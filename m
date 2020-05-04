From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Mon, 04 May 2020 12:08:42 +0000
Message-ID: <86581.c623425405@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-623425405
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akamaus to get to this functionality, you probably need `loginctl` cooperation to tag various devices to various seats (scroll up 4 lines from your link to https://github.com/systemd/systemd/blob/9494b39dac37894628cf5ef405e6bbc18f69bba9/src/login/logind-dbus.c#L1374).

`/run/udev/rules.d` is also a valid location for ephemeral udev rules. I'd guess upstream made a deliberate choice on having these persisted across rebuilds.

We have all NixOS config-generated udev rules in `/etc/udev/rules.d` and don't really have a separate place for "rules created imperatively that should survive reboots". We might want to have, but that's another topic too broad for the scope of this issue.

So my proposal here: What about patching `logind-dbus.c` to put rules in `/run/udev/rules.d` and warn users to persist these rules in their NixOS configuration, by printing a message when running `loginctl attach`?
