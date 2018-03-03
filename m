From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: add hostname to /etc/hosts by default
Date: Sat, 03 Mar 2018 19:30:38 +0000
Message-ID: <36261.rc172026084@nixpkgs.nixlore.dev>
In-Reply-To: <36261.patch.8d1b1af439ae@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev> <36261.patch.8d1b1af439ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261#discussion_r172026084
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -213,6 +213,10 @@ in
>                otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
>            in
>            ''
> +            127.0.0.1 ${cfg.hostName}

It should be possible to disable this behavior.
