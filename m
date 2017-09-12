From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Tue, 12 Sep 2017 13:05:32 +0000
Message-ID: <29019.c328846977@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-328846977
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus thank you. I'm a little unsure why there would be an automount here, seems like `/boot` would be mounted during startup under this config.  Does the module listing actually include `vfat`, `nls-cp437`, and `nls-iso8859-1` before the rebuild? If so, that'd be quite surprising. Anyway, I'm working on deferred mounts/declared automounts, hopefully will manage to get it in before release.
