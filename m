From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 07:30:23 +0000
Message-ID: <25610.rc117177312@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc117043098@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc117043098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117177312
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,80 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd.user.services.kbfs = {
> +      description = "Keybase File System";
> +      requires = [ "keybase.service" ];
> +      path = [ "/run/wrappers" ];
> +      preStart = ''
> +      ${optionalString cfg.createMountPoint

Okay, I'll switch to using `ExecStartPre` :)  

What does `%t` evaluate to? Is there a page of documentation noting these (`%h`, `%t`, etc.) and their value? I'd like to read up on them  

EDIT: Ah, I see it's a systemd thing
