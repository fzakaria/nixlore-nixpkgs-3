From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove networking.networkmanager.dynamicHosts
Date: Fri, 18 Oct 2019 13:16:17 +0000
Message-ID: <71337.c543739478@nixpkgs.nixlore.dev>
In-Reply-To: <71337@nixpkgs.nixlore.dev>
References: <71337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71337#issuecomment-543739478
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess a more sensible name for the option would then be networking.networkmanager.extraHostsDirs. It would then be up to the user to configure the directories and their permissions.

I'd assume it's also sufficient to do something like this:

``` 
environments.etc = {
  target = "NetworkManager/dnsmasq.d/dyndns.conf";	
  text = ''
    hostsdir=/path/to/imperative-hostsdir
  '';
}
```

… and this is simply setting a setting documented in NetworkManager and dnsmasq.

I still consider imperatively adding entries in there as a regular user a hack, or what's the usecase?
