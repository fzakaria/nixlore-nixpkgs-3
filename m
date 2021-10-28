From: "nepella" <nepella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.xkbOptions doesn't take effect
Date: Thu, 28 Oct 2021 20:51:00 +0000
Message-ID: <18173.c954207948@nixpkgs.nixlore.dev>
In-Reply-To: <18173@nixpkgs.nixlore.dev>
References: <18173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18173#issuecomment-954207948
X-GitHub-Login: nepella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this as well. Thanks to Strace, I learned that Home Manager had created a user Systemd unit which called `setxkbmap` with some defaults. Setting `home.keyboard = null;` in my HM configuration solved it.
