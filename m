From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Fri, 31 May 2019 10:24:28 +0000
Message-ID: <56265.rc289336348@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc289294779@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc289294779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r289336348
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -70,25 +70,25 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' - mopidy mopidy - -"

No. I only added the set recursive "Z" option when someone explicitly requested/thought was required.
