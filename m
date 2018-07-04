From: "zonshy" <zonshy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php56-imagick not works
Date: Wed, 04 Jul 2018 03:50:54 +0000
Message-ID: <42975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42975
X-GitHub-Login: zonshy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
php -c /nix/store/xkniya9lvj4agd9ahh0r158687c1qwwi-php.ini -m 
PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/9yc589d9m9cw2mwpfqfnd4p4qcja967d-php-imagick-3.4.3RC1/lib/php/extensions/imagick.so' - /nix/store/9yc589d9m9cw2mwpfqfnd4p4qcja967d-php-imagick-3.4.3RC1/lib/php/extensions/imagick.so: undefined symbol: _emalloc_56 in Unknown on line 0



### Steps to reproduce
/etc/nixos/configuration.nix
...
   environment.systemPackages = with pkgs; [
     wget emacs tmux git php56 php56Packages.imagick
   ];

...
 \#php-fpm enable
  services.phpfpm.phpPackage = pkgs.php56;
  services.phpfpm.phpOptions = ''
date.timezone="Asia/Shanghai"
extension="${pkgs.phpPackages.imagick}/lib/php/extensions/imagick.so"
post_max_size = 100M
upload_max_size = 100M
upload_max_filesize = 20M
memory_limit = 256M
  '';
  services.phpfpm.poolConfigs.mypool = ''
user = nginx
group = nginx
listen = /dev/shm/php-fpm.socket
listen.owner = nginx
listen.group = nginx
listen.mode = 0660

pm = dynamic
pm.max_children = 5
pm.start_servers = 2
pm.min_spare_servers = 1
pm.max_spare_servers = 3

'';



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.03.132803.2f06e04b74e (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42975
