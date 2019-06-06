From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 enables networkmanager, which disables useDHCP, which breaks initrd network
Date: Thu, 06 Jun 2019 03:48:06 +0000
Message-ID: <50832.c499337734@nixpkgs.nixlore.dev>
In-Reply-To: <50832@nixpkgs.nixlore.dev>
References: <50832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50832#issuecomment-499337734
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, NetworkManager enabled as a side effect of enabling a desktop manager is surprising to say the least. To me, this was especially confusing as I was enabling and configuring dhcpcd and configuring for appropriate interfaces - which was working up until I enabled gnome3 for another user.

I'm not positive how exactly, but it would seem as though the config's intent to configure another network "utility/daemon/manager" could result in NetworkManager /not/ being enabled.
