From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Thu, 17 May 2018 22:25:59 +0000
Message-ID: <40692.rc189119238@nixpkgs.nixlore.dev>
In-Reply-To: <40692.patch.ad11b960e9bd@nixpkgs.nixlore.dev>
References: <40692@nixpkgs.nixlore.dev> <40692.patch.ad11b960e9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40692#discussion_r189119238
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -272,6 +272,28 @@ in
>          '';
>        };
>  
> +      logLevel = mkOption {
> +        type = types.str;

I think the log levels are pretty stable,. Perhaps using types.enum is a good idea?
