From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Thu, 18 Jun 2020 17:09:00 +0000
Message-ID: <74847.c646182103@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-646182103
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli that also seems like a nice and easy fix. The implementation is [here](https://github.com/NixOS/nixpkgs/blob/eb73b71df40b7bac8c2e961b217303e6e17c4355/pkgs/os-specific/linux/systemd/0007-hostnamed-localed-timedated-disable-methods-that-cha.patch#L89). This would be a viable alternative to using Polkit (though it might require a reboot after changing `networking.hostName` but I guess that wouldn't be a big problem).
