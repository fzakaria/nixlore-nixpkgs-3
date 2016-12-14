From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban service: improve ssh jail
Date: Wed, 14 Dec 2016 08:27:33 +0000
Message-ID: <21131.c266973043@nixpkgs.nixlore.dev>
In-Reply-To: <21131@nixpkgs.nixlore.dev>
References: <21131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21131#issuecomment-266973043
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b could you please rebase your commits (remove merges) ?
Otherwise, LGMT.
I tested with nixos-build-vms 
```
{
  fail2ban = {pkgs, config, ...}:
    {
      services.openssh.enable = true;
      nixpkgs.system = "i686-linux";
      services.openssh.ports = [ 22  2222 ];
      services.fail2ban.enable = true;
    };
}
``` 
and it works fine.
