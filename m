From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN: custom start command
Date: Thu, 01 Jun 2017 22:10:55 +0000
Message-ID: <26255.c305635042@nixpkgs.nixlore.dev>
In-Reply-To: <26255@nixpkgs.nixlore.dev>
References: <26255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26255#issuecomment-305635042
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right: `configFile` is local variable of the openvpn module and I missed that.
What you could do instead is to just use your own template (most straight forward way).
The updated example would then look like this:

```nix
{
systemd.services.openvpn-foo.serviceConfig.ExecStart = "${pkgs.iproute}/bin/ip netns exec vpn ${pkgs.openvpn}/bin/openvpn --config ${pkgs.writeText "openvpn-config" ''
  # here your openvpn config goes to
''}";
}
```
