From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: disable flat-volumes by default
Date: Sat, 26 Jan 2019 17:55:34 +0000
Message-ID: <54622.c457851349@nixpkgs.nixlore.dev>
In-Reply-To: <54622@nixpkgs.nixlore.dev>
References: <54622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54622#issuecomment-457851349
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this warrants a release notes entry mentioning what this effectively changes to volumes.

If I read correctly, `flat-volumes = no` means that when an application sets its volume, this number gets first scaled by your application-specific volume first. So if you have Firefox on 30%, and the application requests 50%, this will translate to 15% in the end. This in a way sandboxes every application into its own volume range.

`flat-volumes = yes` however makes this number go unscaled through pulseaudio. So when you have Firefox on 30%, and the application requests 50%, this will actually change your setting from 30% to 50%. If you need to keep your volume low because of your amplifier, this of course could blast your ears when it suddenly jumps to 100%.

Somebody correct me if I'm wrong.
