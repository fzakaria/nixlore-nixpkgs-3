From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Fri, 05 May 2023 10:16:54 +0000
Message-ID: <28721.c1536041203@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-1536041203
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to add the following iptables rule to make it work
>
> ```
> networking.firewall.extraCommands = "iptables -t nat -A POSTROUTING -d <destination_ip> -p tcp -m tcp --dport <destination_port> -j MASQUERADE";
> ```
>
> works for both tcp and udp

@busti , thank you very much. It works for me as well.

My UDP port forwarding configuration is following:
```
networking = {
    firewall.extraCommands = "iptables -t nat -A POSTROUTING -d 192.168.171.5 -p udp -m udp --dport 1194 -j MASQUERADE";
    nat.forwardPorts = [
      {
        proto = "udp";
        sourcePort = 11194;
        destination = "192.168.171.5:1194";
      }
    ];
}
```
