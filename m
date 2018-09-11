From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.hostId: fix cmd in description
Date: Tue, 11 Sep 2018 08:08:29 +0000
Message-ID: <46495.rc216579920@nixpkgs.nixlore.dev>
In-Reply-To: <46495.patch.7a42623c23c3@nixpkgs.nixlore.dev>
References: <46495@nixpkgs.nixlore.dev> <46495.patch.7a42623c23c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46495#discussion_r216579920
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -341,7 +341,7 @@ in
>          You should try to make this ID unique among your machines. You can
>          generate a random 32-bit ID using the following commands:
> 
> -        <literal>cksum /etc/machine-id | while read c rest; do printf "%x" $c; done</literal>
> +        <literal>cksum /etc/machine-id | while read c rest; do printf "%08x" $c; done</literal>

I agree `head -c 8 /etc/machine-id` makes more sense.
