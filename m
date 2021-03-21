From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Sun, 21 Mar 2021 09:07:12 +0000
Message-ID: <63899.rc598246610@nixpkgs.nixlore.dev>
In-Reply-To: <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r598246610
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,29 @@
> +{ config, pkgs, lib, ... }:
> +with lib;
> +{
> +  options.programs.kdeconnect = {
> +    enable = mkEnableOption ''
> +      kdeconnect.Note that it will open the TCP and UDP port from
> +      1714 to 1764 as they are needed for its correct working

```suggestion
      1714 to 1764 as they are needed for it to function properly.
      You can use the <option>package</option> to use
      <code>gnomeExtensions.gsconnect</code> as an alternative
      implementation if you use Gnome. 
```
