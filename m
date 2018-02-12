From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartgithg doesn't build
Date: Mon, 12 Feb 2018 22:00:42 +0000
Message-ID: <34912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34912
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error messages:

> [neo@nixos:~/Forks/nixpkgs]$ nix-env -f . -iA smartgithg
> installing ‘smartgithg-17_1_1’
> these derivations will be built:
>   /nix/store/qd1sfr15b53pzcjwgvq7v9gi1hvxnn7c-smartgit-linux-17_1_1.tar.gz.drv
>   /nix/store/8rvpv5ggq1hv77ppzqs0rb279l4amzk8-smartgithg-17_1_1.drv
> these paths will be fetched (55.70 MiB download, 164.32 MiB unpacked):
>   /nix/store/07znl30zwpah3j2vjfjmbxhk8scckr6g-openjdk-8u172b02-jre
>   /nix/store/ic333y63qzc2bmsdk7by89a6giyyy8v7-gnome-vfs-2.24.4
>   /nix/store/myxqmc3mh1cbb8f83g76lcsmlx2lciy0-giflib-5.1.4
>   /nix/store/szb77991pxk965gjhxv3dkh5p1jblv8g-openjdk-8u172b02
> fetching path ‘/nix/store/myxqmc3mh1cbb8f83g76lcsmlx2lciy0-giflib-5.1.4’...
> fetching path ‘/nix/store/ic333y63qzc2bmsdk7by89a6giyyy8v7-gnome-vfs-2.24.4’...
> building path(s) ‘/nix/store/f2n12zvd88cf3jd0db0wcj21vlp9q4bi-smartgit-linux-17_1_1.tar.gz’
> 
> *** Downloading ‘https://cache.nixos.org/nar/043fg830mnyj7c825n9gamyggzbw9dfkclff4vhizpcsirmhazg3.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ic333y63qzc2bmsdk7by89a6giyyy8v7-gnome-vfs-2.24.4’...
> 
> *** Downloading ‘https://cache.nixos.org/nar/05lq7gc3p4ff482xn3yjrrbf5b5ys5rkbb8xh3wvb5cyrh0rxzzd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/myxqmc3mh1cbb8f83g76lcsmlx2lciy0-giflib-5.1.4’...
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 65216  100 65216    0     0   192k      0 --:--:-- --:--:-- --:--:--  192k
> 
> 100  639k  100  639k    0     0  1169k      0 --:--:-- --:--:-- --:--:-- 1167k
> 
> fetching path ‘/nix/store/07znl30zwpah3j2vjfjmbxhk8scckr6g-openjdk-8u172b02-jre’...
> 
> *** Downloading ‘https://cache.nixos.org/nar/0ccd28sjnnhkw3048ydj3wpvswy2ynbm7x61n9a31ylr7x425inb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/07znl30zwpah3j2vjfjmbxhk8scckr6g-openjdk-8u172b02-jre’...
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> trying http://www.syntevo.com/static/smart/download/smartgit/smartgit-linux-17_1_1.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   267    0   267    0     0   1500      0 --:--:-- --:--:-- --:--:--  1500
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404 
> error: cannot download smartgit-linux-17_1_1.tar.gz from any mirror
> builder for ‘/nix/store/qd1sfr15b53pzcjwgvq7v9gi1hvxnn7c-smartgit-linux-17_1_1.tar.gz.drv’ failed with exit code 1
> killing process 24383
> cannot build derivation ‘/nix/store/8rvpv5ggq1hv77ppzqs0rb279l4amzk8-smartgithg-17_1_1.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/8rvpv5ggq1hv77ppzqs0rb279l4amzk8-smartgithg-17_1_1.drv’ failed

or:

> [neo@nixos:~/Forks/nixpkgs]$ nix-env -i smartgithg
> installing ‘smartgithg-17_1_1’
> these derivations will be built:
>   /nix/store/wvpylsy6w714kv5kny5sbdavj9wnjd67-smartgit-linux-17_1_1.tar.gz.drv
>   /nix/store/rl16prrhbjrl61vrfxlcfmdvfzlc9qqz-smartgithg-17_1_1.drv
> building path(s) ‘/nix/store/f2n12zvd88cf3jd0db0wcj21vlp9q4bi-smartgit-linux-17_1_1.tar.gz’
> 
> trying http://www.syntevo.com/static/smart/download/smartgit/smartgit-linux-17_1_1.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   267    0   267    0     0   1289      0 --:--:-- --:--:-- --:--:--  1289
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404 
> error: cannot download smartgit-linux-17_1_1.tar.gz from any mirror
> builder for ‘/nix/store/wvpylsy6w714kv5kny5sbdavj9wnjd67-smartgit-linux-17_1_1.tar.gz.drv’ failed with exit code 1
> cannot build derivation ‘/nix/store/rl16prrhbjrl61vrfxlcfmdvfzlc9qqz-smartgithg-17_1_1.drv’: 1 dependencies couldn't be built
> error: build of ‘/nix/store/rl16prrhbjrl61vrfxlcfmdvfzlc9qqz-smartgithg-17_1_1.drv’ failed

### Steps to reproduce

nix-env -i smartgithg

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2964.3e349a2b98b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2964.3e349a2b98b, nixpkgs-unstable-18.03pre127302.e860b651d6e, nixos-unstable-18.03pre118631.66b63d2f5a"`
 - channels(neo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34912
