From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 10:56:03 +0000
Message-ID: <85699.rc412880624@nixpkgs.nixlore.dev>
In-Reply-To: <85699.rc412635182@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev> <85699.rc412635182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#discussion_r412880624
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dropbox.nix b/nixos/modules/services/networking/dropbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  config = mkIf (cfg.enable || cfg.install) {
> +
> +    environment.systemPackages = with pkgs; [ dropbox-cli ];
> +
> +    systemd.user.services.dropbox = {
> +      description = "Dropbox daemon";
> +      after = [ "xembedsniproxy.service" ];

@peterhoeg can you comment on the dependency on `xembedsniproxy.service`? What is its purpose?
