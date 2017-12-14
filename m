From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio: Disable flat volume?
Date: Thu, 14 Dec 2017 15:58:06 +0000
Message-ID: <5632.c351752544@nixpkgs.nixlore.dev>
In-Reply-To: <5632@nixpkgs.nixlore.dev>
References: <5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-351752544
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my espectation (no surprise here) : 
1a- we always manage global volume by default.
2a- if we change volume on specific sink, it would be relative on global volume
3- if a sink disappear and reappear (hotplug on headphone ?), pulse audio must remmember the last value according sink identity (hardware id ?)

An alternative way to do : 
1b,2b- ignore global volume. By default, if we manage volume, we just manage sink volume.

My trouble : 
https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-351437293
