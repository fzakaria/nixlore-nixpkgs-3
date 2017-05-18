From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 07:38:15 +0000
Message-ID: <25610.rc117178458@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc117043774@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc117043774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117178458
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.user.services.keybase = {
> +      description = "Keybase service";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/keybase service --auto-forked

I don't think it's necessary, really. I only chucked it in there as that's what you get when running from a shell - so, yeah we can probably drop this. I'll remove it and test it, along with all the other changes.
