From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tinc -netdev systemd service can fail with ioctl(TUNSETIFF): Device or resource busy
Date: Wed, 31 Oct 2018 14:19:00 +0000
Message-ID: <27070.c434704624@nixpkgs.nixlore.dev>
In-Reply-To: <27070@nixpkgs.nixlore.dev>
References: <27070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27070#issuecomment-434704624
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 OK so I think this is due to using `networking.interfaces` to configure the tinc address: tinc creates the interface long after `sys-subsystem-net-devices-tinc.${name}.device` has failed.

As a consequence, somehow the device never gets up (as shown by `ip a`) and tinc fails to actually exchange data, even though tinc shows as correctly linked everywhere.

I suggest reverting this change on 18.09 and documenting as a backwards-compatibility-breaking change for 19.03 that using tinc with static addresses set via `networking.interfaces` now requires a manual setting for the `virtual` and `virtualType` parameters.

I can confirm that adding these two parameters to my local configuration fixes tinc here.
