From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Wed, 13 May 2020 08:05:49 +0000
Message-ID: <87661.c627821514@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-627821514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 this is actually what this module does. It does `mkOverride 900` so services can override the sandboxing, for example Docker could use
> 
> ```nix
> {
>   sandbox = 2;
>   serviceConfig.ProtectControlGroups = false;
> }
> ```

I mean we could enable some sane default options all systemd services without having to enable `sandbox` explicitly.
