From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Thu, 18 Jun 2020 15:09:01 +0000
Message-ID: <74847.c646082785@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-646082785
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some additional information:
- This is broken due to one of our downstream systemd patches (`pkgs/os-specific/linux/systemd/0007-hostnamed-localed-timedated-disable-methods-that-cha.patch`) that forbids setting the hostname via D-Bus (sd-bus).
- I see the following possible fixes (though there might be better ways):
  - Allow changing the hostname via systemd if `networking.hostName` is empty (but this might be a bit difficult to implement and maintain, depending on how we implement it)
  - Always allow changing the hostname via systemd (easy to implement, but might not be desirable, especially with tools like NetworkManager)
  - Patch NetworkManager (and other tools) to use a different mechanism to set the hostname (but this is probably a bad idea as that requires elevated privileges).
