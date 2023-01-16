From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Mon, 16 Jan 2023 10:43:48 +0000
Message-ID: <55886.c1383846674@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-1383846674
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, but i see these collisions.
```
warning: collision between `/nix/store/4d8c788ybw5n4ri641qb62gqi3yggf2c-python3-3.10.9-env/bin/spyder' and `/nix/store/69a85zpv7xqav5libllcjj6890asc4yi-python3.10-spyder-5.4.0/bin/spyder'
created 5391 symlinks in user environment
building '/nix/store/a7pndlangpz81pj8s5mv9n57lcw02hhm-system_fish-completions.drv'...
warning: collision between `/nix/store/di51kknqy5za0sxcj2jk5b33a926a2p8-RStudio-2022.07.1+554-wrapper/bin/rstudio' and `/nix/store/x7x42vd0zap2ikin8bh5hp8n7q68455v-RStudio-2022.07.1+554/bin/rstudio'
warning: collision between `/nix/store/zp59lpcwibdz3vn3hjwwrkmqdcn2gsqf-neovim-0.8.1/bin/nvim' and `/nix/store/lrkgkbk1qsj1z842hb59x2g87q26yj7x-neovim-0.8.1/bin/nvim'
warning: collision between `/nix/store/zp59lpcwibdz3vn3hjwwrkmqdcn2gsqf-neovim-0.8.1/bin/nvim-python3' and `/nix/store/lrkgkbk1qsj1z842hb59x2g87q26yj7x-neovim-0.8.1/bin/nvim-python3'
created 571 symlinks in user environment
building '/nix/store/hcdvw3j6z0vvvja099dpaw8yij2z160m-man-cache.drv'...
warning: collision between `/nix/store/zp59lpcwibdz3vn3hjwwrkmqdcn2gsqf-neovim-0.8.1/share/applications/nvim.desktop' and `/nix/store/lrkgkbk1qsj1z842hb59x2g87q26yj7x-neovim-0.8.1/share/applications/nvim.desktop'
```

```
➜  ~ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.1611.a83ed85c14f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
