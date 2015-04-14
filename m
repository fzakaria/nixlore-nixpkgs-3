From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 21:33:10 +0000
Message-ID: <7272.c93070889@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-93070889
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman, so you are using the same config within hydra, where you provide a non-default value and call the expression your-self, or with NixOS lib's which does not provide this argument.

So far I have ideas on how to make a work-around, but it would imply that you modify the evalModule call of NixOS, which is not what you are looking for.  I think I can do something like:

```
{ config, lib, hydra_path ? "/home/me/hydra", ... }:

{
  imports = [ "${hydra_path}/hydra-module.nix" ];
  importsArgs = [ "hydra_path" ];
  …
}
```

would that be ok for you if this is doable?
