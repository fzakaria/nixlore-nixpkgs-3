From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Sun, 04 Mar 2018 05:53:46 +0000
Message-ID: <36274.rc172038055@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r172038055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,36 +638,178 @@ sub multiLineList {
> [...]
> -  # Or disable the firewall altogether.
> +
> +  # WARNING! WARNING! WARNING! INSECURE!
> +  #
> +  # To disable the firewall altogether use the following.
> +  #
> +  # Use only inside trusted networks behind IPv4 NAT and without IPv6
> +  # support or else bad people across the galaxy will be able to

Only because the network has ipv6, does not mean your router does not block incoming connections to you IP.
And also NAT is not a firewall.

Suggestion:

```
Disable your firewall only in trusted networks with inbound firewalls or if your services are supposed to public on the internet.
```
