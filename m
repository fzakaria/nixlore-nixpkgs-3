From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.pulseaudio.enable conflicts with sound.mediaKeys.enable
Date: Wed, 21 Aug 2019 03:52:56 +0000
Message-ID: <66854.c523284577@nixpkgs.nixlore.dev>
In-Reply-To: <66854@nixpkgs.nixlore.dev>
References: <66854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66854#issuecomment-523284577
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have a way to solve this in a reasonably sane way. I'll submit a pull request when I have a working proof of concept, but I've got most of the code written I'm just out of time today. Basically, I'm thinking to add a record to the bindings attribute set to toggle an actkbd user service instead of a system wide service if both sound and pulseaudio are enable. In theory, I can just define a systemd user service in terms of the existing system-wide service, that way the addition to complexity is minimal and there remains a single source of truth. Then I can use pactl to change the volume in the user service. If just alsa is enabled the regular behavior prevails.

Essentially, the functionality of the service doesn't change. A user still doesn't need to enable for desktop environments. But people running window managers can have the proper functionality and volume control will still work properly outside of x11 e.g. running retroarch directly in a tty shell.
