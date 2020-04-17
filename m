From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Fri, 17 Apr 2020 06:52:23 +0000
Message-ID: <84522.rc410025282@nixpkgs.nixlore.dev>
In-Reply-To: <84522.patch.b0d5032ee4a1@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev> <84522.patch.b0d5032ee4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#discussion_r410025282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -7,7 +7,7 @@ with lib;
>  
>  {
>    meta = {
> -    maintainers = [ maintainers.joachifm ];
> +    maintainers = [ maintainers.joachifm maintainers.emily ];

Maybe one should mention in `meta.doc = ./hardened.xml;` that in order to use Firefox with this profile, one has to reset the memory allocator:

https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-614903630

cc @Flakebi
