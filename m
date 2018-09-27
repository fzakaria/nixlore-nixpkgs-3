From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Thu, 27 Sep 2018 13:13:30 +0000
Message-ID: <40434.rc220917168@nixpkgs.nixlore.dev>
In-Reply-To: <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r220917168
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -212,19 +216,35 @@ in
> [...]
> -          Attribute set of workers to start.
> +	  Attribute set of workers to start. By default, controller and
> +          self-scanning proxy worker are started.
>          '';
>          default = {
> -          normal = {};
>            controller = {};
> +          rspamd_proxy = {};

This is a good default but should be also mentioned in the release notes.
