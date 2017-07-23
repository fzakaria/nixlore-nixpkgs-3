From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Sun, 23 Jul 2017 22:28:14 +0000
Message-ID: <27535.c317286887@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-317286887
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say it's impossible: switching network happens at "runtime" and the option is set once when you build the configuration. Anyway you don't have to switch the configuration just for that.
All `networking.proxy.<protocol>` does is setting the environment variable `<protocol>_proxy`. You only need to change it from the shell, or write a function/script to toggle it.
