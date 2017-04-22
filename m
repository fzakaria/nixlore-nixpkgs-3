From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sat, 22 Apr 2017 15:03:28 +0000
Message-ID: <22014.c296379209@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-296379209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to work very well, except firewall doesnt work:

    firewall = {
      enable = true;
      allowPing = true;
      allowedTCPPorts = [
        22 # sshd
      ];
    };

Apr 22 16:59:02 nixos systemd[1]: Starting Firewall...
Apr 22 16:59:02 nixos firewall-start[12601]: iptables: No
chain/target/match by that name.
Apr 22 16:59:02 nixos systemd[1]: firewall.service: Main process exited,
code=exited, status=1/FAILURE
Apr 22 16:59:02 nixos systemd[1]: Failed to start Firewall.
Apr 22 16:59:02 nixos systemd[1]: firewall.service: Unit entered failed
state.
Apr 22 16:59:02 nixos systemd[1]: firewall.service: Failed with result
'exit-code'.

is that expected?
