From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Fri, 18 Oct 2019 23:40:26 +0000
Message-ID: <71362.c544008809@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-544008809
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess it might be a good idea to try adding
```
StateDirectory = "spotifyd";
RuntimeDirectory = "spotifyd";
```

to the [systemd service config](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/spotifyd.nix#L30).

If I was accepting a PR I'd want to add 
```
ProtectHome=true 
PrivateTmp=true
```

as well.
