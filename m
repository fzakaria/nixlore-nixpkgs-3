From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sat, 15 Oct 2016 17:10:26 +0000
Message-ID: <19498.rc83536198@nixpkgs.nixlore.dev>
In-Reply-To: <19498.patch.6c7a605714b8@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev> <19498.patch.6c7a605714b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#discussion_r83536198
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
> @@ -0,0 +1,119 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.home;
> +        ExecStartPre = "${pkgs.git}/bin/git config --global --add http.sslCAinfo /etc/ssl/certs/ca-certificates.crt";

this adds a new line per start.
I would prefer the following instead:

```
ExecStartPre = "${pkgs.git}/bin/git config --global --replace-all http.sslCAinfo /etc/ssl/certs/ca-certificates.crt";
```
