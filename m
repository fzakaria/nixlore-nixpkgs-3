From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sun, 21 Jan 2018 19:20:36 +0000
Message-ID: <33673.c359272849@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-359272849
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 
I didn't change everything exactly like you asked.

I'm not convinced making the top package jupyter a function is such a great idea.
The error message that I got when running `nix-env -i jupyter` or trying to add jupyter in my `environment.systemPackages` without giving it a kernelDefinition where unhelpful and I think will lead to a lot of head scratching by first time users. 
```
error: The option value `environment.systemPackages.[definition 1-entry 1]' in `...configuration.nix' is not of type `package'.
```
Even if I give a default argument, the function still needs to be called.

It seems to me that override is a standard way of providing customizability to packages and will avoid a lot of pain while imo not reducing understandability or ease of use.

As always I'm ready to discuss this further. And thank you for your helpfull corrections.
