From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Thu, 27 Sep 2018 14:16:58 +0000
Message-ID: <40434.rc220941719@nixpkgs.nixlore.dev>
In-Reply-To: <40434.rc199333567@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.rc199333567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r220941719
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -323,6 +372,7 @@ in
>          value = {
>            description = "Rspamd socket ${toString each.index} for worker ${each.name}";
>            wantedBy = [ "sockets.target" ];
> +          after = optional (each.name == "rspamd_proxy") "postfix.service";

> This should be not required when socket activation is used.

You are right this line is not required. But thought this line is at best redundant and in my opinion also wrong since you want the socket to be created before not after the service, there is some logic behind adding an explicit dependency between postfix and the socket. In situations where the socket and postfix has been manually stopped an explicit dependency makes systemd also start the socket when you start postfix.

But I think this would have been a better way to add the dependency:
```
systemd.services.postfix = mkIf cfg.postfix.enable {
  after = [ "rspamd-normal-1.socket" ];
  requires = [ "rspamd-normal-1.socket" ];
}
```
