From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: nf_conntrack: table full, dropping packet
Date: Sun, 22 Jan 2017 16:13:39 +0000
Message-ID: <12987.c274340266@nixpkgs.nixlore.dev>
In-Reply-To: <12987@nixpkgs.nixlore.dev>
References: <12987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12987#issuecomment-274340266
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we even need connection tracking if we don't use NAT?

This line from `nixos/modules/services/networking/firewall.nix` is the culprit:

```
    # Accept packets from established or related connections.
    ip46tables -A nixos-fw -m conntrack --ctstate ESTABLISHED,RELATED -j nixos-fw-accept
```
