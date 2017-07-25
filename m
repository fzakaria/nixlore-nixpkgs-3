From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Tue, 25 Jul 2017 12:15:14 +0000
Message-ID: <27535.c317719143@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-317719143
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this happens because the nix-daemon is doing the actual downloading and it gets the proxy variable from the systemd unit file.

    $ systemctl cat nix-daemon | grep proxy
    Environment="http_proxy=http://localhost:8118"

So... no, you do have to switch the configuration to change it effectively in this case.
