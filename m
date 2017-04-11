From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN - unnecessary patch
Date: Tue, 11 Apr 2017 07:02:30 +0000
Message-ID: <24817.c293169723@nixpkgs.nixlore.dev>
In-Reply-To: <24817@nixpkgs.nixlore.dev>
References: <24817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24817#issuecomment-293169723
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the patch as openvpn indeed does systemd-notify on its own.
But I do not see how this is related to your problem. Openvpn would be still stopped before the mountpoint is unmounted by openvpn. The mount would need an `After=` dependency, so it is stopped before the openvpn service: https://www.freedesktop.org/software/systemd/man/systemd.mount.html
