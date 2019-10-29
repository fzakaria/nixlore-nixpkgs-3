From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFE(nixos): Add generic target for internet accessibility
Date: Tue, 29 Oct 2019 14:03:05 +0000
Message-ID: <70960.c547435267@nixpkgs.nixlore.dev>
In-Reply-To: <70960@nixpkgs.nixlore.dev>
References: <70960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70960#issuecomment-547435267
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I don't understand you.

So the situation is like this. During startup systemd reaches `network-online.target`, but at this point internet may not be accessible. For example, I have NetworkManager+Gnome Shell, and I have to type in login-password to get access to keyring, which has password for my WiFi. This all happens after `multi-user.target`, so it happens after `network-online.target`

After laptop sleep-resume, WiFi needs some time (up to 15-20 sec) to actually reconnect to my router, so `network-online.target` should have better internet checks than `requires = [ "resume.target" ];`.

It may be that `network-online.target` works best with `networkd`, and doesn't work with NetworkManager. I can change this issue name if that is the case.
