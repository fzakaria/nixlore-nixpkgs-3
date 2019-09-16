From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove dependencies on local-fs.target
Date: Mon, 16 Sep 2019 14:00:38 +0000
Message-ID: <67858.rc324691619@nixpkgs.nixlore.dev>
In-Reply-To: <67858.patch.f74735c9d7e7@nixpkgs.nixlore.dev>
References: <67858@nixpkgs.nixlore.dev> <67858.patch.f74735c9d7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67858#discussion_r324691619
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/triggerhappy.nix b/nixos/modules/services/hardware/triggerhappy.nix
> @@ -102,7 +102,6 @@ in
>  
>      systemd.services.triggerhappy = {
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "local-fs.target" ];

Why remove the `after` clause? Won't this change the semantics?
