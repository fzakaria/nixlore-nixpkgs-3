From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to autoconnect on login
Date: Wed, 25 Sep 2019 06:20:21 +0000
Message-ID: <69368.c534872099@nixpkgs.nixlore.dev>
In-Reply-To: <69368@nixpkgs.nixlore.dev>
References: <69368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69368#issuecomment-534872099
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mudrii Does it connect to wlan with a password that's stored in some keyring (e.g., gnome keyring)? I guess the problem is that the secrets service isn't up yet, then network manager requests it and it gets up, but for some reason network manager doesn't get the secrets.. If I just restart the network manager after login (`sudo systemctl restart NetworkManager`), it connects automatically. So I believe it's somehow related to not finding the password at first..
