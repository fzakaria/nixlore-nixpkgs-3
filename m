From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tinc -netdev systemd service can fail with ioctl(TUNSETIFF): Device or resource busy
Date: Wed, 31 Oct 2018 14:17:35 +0000
Message-ID: <27070.c434704177@nixpkgs.nixlore.dev>
In-Reply-To: <27070@nixpkgs.nixlore.dev>
References: <27070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27070#issuecomment-434704177
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog we also notice this yesterday. One needs to use `ip link set $INTERFACE up` in `tinc-up` as shown here https://wiki.archlinux.org/index.php/Tinc#Configuration_of_alpha
Sorry for breaking configuration I did not notice that because networkd is doing this automatically.
In the long run this is the better approach because currently it is very racy and delays the boot significantly.
It would be great if we can add this to the release notes as well.
