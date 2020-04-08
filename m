From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 08 Apr 2020 23:52:51 +0000
Message-ID: <82920.c611252000@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-611252000
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* videobridge now connects to prosody as a user, not a component - this is the recommended setup for jvb2 and Debian package also now does it
* switch to jvb2's new [configuration format](https://github.com/jitsi/jitsi-videobridge/blob/master/CONFIG.md) - `services.jitsi-meet.videobridge.config` is now `attrs` instead of `attrsOf str` (edit: use `services.jitsi-meet.videobridge.extraProperties` to set IP addresses for NAT)
* update to latest stable versions, adopt version numbers from Debian packages
* rebase on top of current NixOS Unstable
* move jitsi-meet package under `pkgs/servers/web-apps` and module under `modules/services/web-apps`

**If you are upgrading from previous iteration of this PR please delete `/var/lib/jitsi-meet/secrets` and run `systemctl restart jitsi-meet-init-secrets`.**

Apologies for breaking changes but I wanted to switch to the new configuration format before this gets merged. The old one is probably going to be supported for quite a long time but I suppose it's better to switch now when just a few people use the module.

Hopefully I won't make much more changes to the module so please review. I'll start pestering people to merge this when 20.03 is released. Meanwhile please use the module from NUR.
