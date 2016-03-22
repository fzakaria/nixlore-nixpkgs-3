From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd Capabilities issue
Date: Tue, 22 Mar 2016 22:09:30 +0000
Message-ID: <11184.c200053059@nixpkgs.nixlore.dev>
In-Reply-To: <11184@nixpkgs.nixlore.dev>
References: <11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11184#issuecomment-200053059
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I wonder if `Capabilities` supports that syntax at all; `cap_from_text()` would, but systemd uses `cap_from_name()`.

Anyway, the following configuration allows me to run transmission unprivileged, listening and responding to queries on port 80:

``` nix
{
  services.transmission.enable = true;
  services.transmission.port = 80;
  systemd.services.transmission.serviceConfig.AmbientCapabilities = "cap_net_bind_service";
}
```

I think this issue can be closed, as it's a problem with the user's configuration, not the service itself.
