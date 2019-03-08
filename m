From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure waagent: 2.0 -> 2.2.36
Date: Fri, 08 Mar 2019 15:56:13 +0000
Message-ID: <56986.rc263828245@nixpkgs.nixlore.dev>
In-Reply-To: <56986.patch.6967c0e26886@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev> <56986.patch.6967c0e26886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986#discussion_r263828245
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
> @@ -7,12 +7,13 @@ let
>    cfg = config.virtualisation.azure.agent;
>  
>    waagent = with pkgs; stdenv.mkDerivation rec {
> -    name = "waagent-2.0";
> +    name = "waagent-2.2";
> +    version = "2.2.36";

Use
```nix
{
  pname = "waagent";
  version = "2.2.36";
}
```

then name is automatically set to `"waagent-2.2.36"`
