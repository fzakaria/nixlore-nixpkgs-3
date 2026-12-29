From: "pranav-sivaraman" <pranav-sivaraman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: handle empty /etc/machine-id
Date: Tue, 29 Dec 2026 14:29:01 +0000
Message-ID: <605193.c8188777283@nixpkgs.nixlore.dev>
In-Reply-To: <605193@nixpkgs.nixlore.dev>
References: <605193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605193#issuecomment-8188777283
X-GitHub-Login: pranav-sivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142901.cKc7BL-xJztnREoNAIGjHXLqkmpXVZNJFj6kW857jAY@z>

>  bootctl install tries to write /etc/kernel/entry-token and hits the read-only /etc

So after applying this fix I did hit this and there was a fix in `systemd` that handled this edge case https://github.com/systemd/systemd/pull/44843. Current version of `systemd` in nixpkgs does not have this patch, but I have verified that patching `systemd` will then fix this issue. 

EDIT: plus doing the following as well not sure if it's correct
```nix
      environment.etc."kernel/entry-token" = {
        text = "${config.system.nixos.distroId}\n";
        mode = "0444";
      };
```
