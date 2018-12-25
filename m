From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager needs dconf as runtime dependencie to store settings
Date: Tue, 25 Dec 2018 18:22:41 +0000
Message-ID: <52777.c449866799@nixpkgs.nixlore.dev>
In-Reply-To: <52777@nixpkgs.nixlore.dev>
References: <52777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449866799
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like if we could specify 

```nix
{
  passthru.globals.requiredDbusInterfaces = [ "ca.desrt.dconf" ];
}
```

and dconf package would have

```nix
{
  passthru.globals.providedDbusInterfaces = [ "ca.desrt.dconf" ];
}
```

and then `nixos-rebuild` would warn the user when the global requirements are not met.
