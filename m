From: "of-the-stars" <of-the-stars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Thu, 11 Dec 2025 23:29:26 +0000
Message-ID: <19154.c3644221915@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-3644221915
X-GitHub-Login: of-the-stars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still broken? I managed to make it work by following these steps:
> 
>     1. Enabled the `programs.k3b` module in the system configuration (Note: as of today this is actually [broken](https://github.com/NixOS/nixpkgs/issues/348919), and you'll need to manually add `kdePackages.k3b` to your system packages and [these lines](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/k3b.nix#L32-L47) to your config)
> 
>     2. Enabled the `services.udisks2` module in the system configuration
> 
>     3. Added my user to the `cdrom` group by appending it to my `users.users.[name].extraGroups` list
> 
>     4. Launched K3b, navigated to `Settings > Configure K3b... > Programs` and checked `/run/wrappers/bin/cdrdao` along with `/run/wrappers/bin/cdrecord`

this worked perfectly for me after k3b suddenly broke for me on 25.11 stable!
