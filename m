From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Fri, 10 Jul 2020 13:49:19 +0000
Message-ID: <86730.c656686735@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-656686735
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also leads to the incorrect time being displayed in World Clocks section in the notification panel of the Gnome Shell:

![gnome-shell-notifications-world-clocks-issue](https://user-images.githubusercontent.com/209175/87160780-d9d42300-c306-11ea-9f65-66d5cb77b7a9.png)

I originally [filed the issue upstream](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/2980), but after debugging it I found that it's NixOS-specific and boils down to the following lines we have: https://github.com/NixOS/nixpkgs/blob/af5accfa96c23a9a649e19321abb5e0ae24c259f/nixos/modules/services/x11/desktop-managers/gnome3.nix#L308-L309

I believe we should find a better way to handle PATH than erasing the whole environment.
