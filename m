From: "FranklinYu" <FranklinYu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note for necessary step of setting password
Date: Thu, 04 Jun 2020 08:06:42 +0000
Message-ID: <87863.c638682746@nixpkgs.nixlore.dev>
In-Reply-To: <87863@nixpkgs.nixlore.dev>
References: <87863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87863#issuecomment-638682746
X-GitHub-Login: FranklinYu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Sorry, I’m not sure how these two options are related to this note here. This note is only about the step of running

```console
# nixos-install
```

as well as steps after that. IMO the two configuration options you mention should be specified in the step above it, namely

> You should then edit `/mnt/etc/nixos/configuration.nix` to suit your needs:
>
> ```console
> # nano /mnt/etc/nixos/configuration.nix
> ```

As for the recommendation of `nixos-enter`, I don’t see why we would prefer it over simply *not* using `--no-root-passwd`, since both are intended for the same scenario (interactive installation).

I’m not yet familiar with NixOS so please don’t hesitate to correct my mistakes above.
