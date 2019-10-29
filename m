From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.network.dhcpNetworks: init nixos option
Date: Tue, 29 Oct 2019 20:29:33 +0000
Message-ID: <72044.c547615057@nixpkgs.nixlore.dev>
In-Reply-To: <72044@nixpkgs.nixlore.dev>
References: <72044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72044#issuecomment-547615057
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`useNetworkd` is still marked as experimental, and defaulting to dhcp on a lot of interfaces leads to multiple problems, as explained in https://github.com/NixOS/nixpkgs/pull/71790 and linked issues.

Users that want above functionality regardless, can still accomplish the same functionality by manually setting something like that:

```
systemd.network.networks."10-dhcp-convenience" = {
  matchConfig.Name = "en* wl*";
  DHCP = "yes";
};
```

I'm also not in favour of introducing such an option. Providing some out of the box experience for installation media is definitely something we don't want to break, but I don't think this PR is the right way to go forward, especially given we want to redesign the provided options in the networkd sprint.
