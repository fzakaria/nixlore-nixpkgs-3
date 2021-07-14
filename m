From: "gadtfly" <gadtfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Wed, 14 Jul 2021 18:50:28 +0000
Message-ID: <54387.c880129348@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-880129348
X-GitHub-Login: gadtfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's where I'm at with this issue on my system:

* Booting the system successfully runs `90-alsa-restore.rules`
* That `90-alsa-restore.rules` run successfully runs `alsactl restore`
* That `alsactl restore` run successfully restores the previously-saved ALSA volume
* **PulseAudio starting or restarting resets the ALSA volume to its default value** (undoing any `alsactl restore`, or manual `alsamixer` changes, or whatever)
