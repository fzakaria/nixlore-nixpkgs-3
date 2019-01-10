From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: put custom options before generated options
Date: Thu, 10 Jan 2019 18:38:40 +0000
Message-ID: <53767.rc246874540@nixpkgs.nixlore.dev>
In-Reply-To: <53767.rc246864313@nixpkgs.nixlore.dev>
References: <53767@nixpkgs.nixlore.dev> <53767.rc246864313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53767#discussion_r246874540
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -77,5 +84,10 @@ in {
>                         " server_lazy true");
>  
>      };
> +
> +    subtest "configuration", sub {
> +      $client->succeed("ssh -G other_server | grep -i 'addressfamily any'");
> +      $client->succeed("ssh -G example_server | grep -i 'addressfamily inet'");

Fair enough, will drop that commit.
