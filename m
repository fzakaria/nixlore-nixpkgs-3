From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Wed, 13 May 2020 07:19:47 +0000
Message-ID: <87661.c627797837@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-627797837
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think `sandbox = 2` is a bit optimistic and won't play nice with other security mechanisms we have (ProtectSystem and DynamicUser don't play well with `systemd.services._name_.confinement`); I'd rather see something more integrated if possible...

For example `PrivateDevice=yes` will mount a new `/dev` within the service chroot, but with confinement set to `full` it will actually lower the service security because there is now a /dev that didn't exist before! this stuff really isn't obvious to compose. And yes it's not reflected in systemd-analyse security as they don't know about what we've done.
So maybe we can do something more well thought out with the existing confinement module e.g. extend `confinement.mode` to have intermediate levels maybe?

For some other missing options though (mostly sandbox 1, ProtectHostname or RestrictRealtime really make sense to have always set by default... Even RestrictAddressFamilies...), I like the idea but I think it will be tricky.. Maybe a 3-steps process, like:
 - add option
 - let services use it and set workarounds if required
 - make option default (conditioned on stateVersion)
I'm not too sure how nixos deals with this kind of changes usually, just setting it by default based on stateVersion might work?
But just adding the option isn't enough for me, many system modules that could benefit from it will never use it.

cc @aszlig for further opinion on this, I'm just a user of his superb confinement module :)
