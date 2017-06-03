From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-boot-builder.py: add support for profiles
Date: Sat, 03 Jun 2017 05:50:45 +0000
Message-ID: <26318.rc119980220@nixpkgs.nixlore.dev>
In-Reply-To: <26318.patch.a5b1bf03e901@nixpkgs.nixlore.dev>
References: <26318@nixpkgs.nixlore.dev> <26318.patch.a5b1bf03e901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26318#discussion_r119980220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -77,36 +88,45 @@ def mkdir_p(path):
> [...]
>      gen_lines.pop()
> -    return [ int(line.split()[0]) for line in gen_lines ]
> +    return [ (profile, int(line.split()[0])) for line in gen_lines ]
>  
>  def remove_old_entries(gens):
> -    slice_start = len("@efiSysMountPoint@/loader/entries/nixos-generation-")
> -    slice_end = -1 * len(".conf")
> +    rex_profile = re.compile("^@efiSysMountPoint@/loader/entries/nixos-(.*)-generation-.*\.conf$")

Here as well. We need backward-compatible code.
