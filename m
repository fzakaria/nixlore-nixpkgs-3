From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Sat, 21 Apr 2018 16:27:51 +0000
Message-ID: <39118.c383310623@nixpkgs.nixlore.dev>
In-Reply-To: <39118@nixpkgs.nixlore.dev>
References: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118#issuecomment-383310623
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I interface with this machine chiefly over ssh and since this is a local network, I don’t have a pretext to be worried about network breaking, which is why I don’t tend to use something like nohup or tmux. This is the first time over, I think, a year of nixos use that `nixos-rebuild switch` decides to restart networking in such a crude manner – it never happened before even after I changed network configuration.

However, no network configuration changes have been made so I had no reason to believe nixos-rebuild would restart networking (it seems it actually restarted *every* service there is) this time either.

It would be ideal to me if there was a way to block `nixos-rebuild switch` *if* it would involve killing networking or the ssh daemon – otherwise this will definitely hit me again when I expect this the least.

---

I’ll keep in mind to only ever use `--upgrade` in conjunction with `boot`.
