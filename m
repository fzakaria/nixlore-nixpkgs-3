From: "UnderTheCarpet" <UnderTheCarpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When enable private network, NixOS container fail to start if hostname too long
Date: Tue, 16 Oct 2018 17:22:49 +0000
Message-ID: <15682.c430323732@nixpkgs.nixlore.dev>
In-Reply-To: <15682@nixpkgs.nixlore.dev>
References: <15682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15682#issuecomment-430323732
X-GitHub-Login: UnderTheCarpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this again with this (simplified) config:
```
containers.anamelongerthanten = {
    # network configuration
    privateNetwork = true;
    hostAddress = "10.0.1.21";
    localAddress = "10.0.2.21";
    autoStart = true;

    config =
         { config, pkgs, ... }: { ...};
};
```
I'm not too familiar with nix, does the assertion in #30127 also work when the interface name is derived from the container name?
