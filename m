From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: /var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied)
Date: Tue, 12 May 2020 19:53:46 +0000
Message-ID: <87698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87698
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I made some change to my config, ran `nixos-rebuild switch` and I got some permission denied errors.

**To Reproduce**
Steps to reproduce the behavior:

Note that I don't use `proxy_store on` on the machine I got the problem with.

```nix
  services.nginx = {
    enable = true;
    enableReload = true;

    virtualHosts = {
      "default" = {
        default = true;
        locations."/" = {
          proxyPass = "https://google.com";
          extraConfig = ''
          proxy_store on;
          '';
        };
      };
    };
  };
```

```
May 12 19:48:18 nixos nginx[28867]: 2020/05/12 19:48:18 [crit] 28867#28867: *114 open() "/var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied) while reading upstream, client: 192.168.2.10, server: default, request: "GET /?c=home HTTP/1.1", upstream: "https://172.217.0.238:443/?c=home", host: "192.168.2.47"
```

**Expected behavior**

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
It only happens with `enableReload = true;`.

nobody vs nginx?
```
[bbigras@nixos:~]$ sudo ls -l /var/spool/nginx/
total 28
drwx------  2 nobody nginx 4096 May 12 15:47 client_body_temp
drwx------  2 nobody nginx 4096 May 12 15:47 fastcgi_temp
drwx------  4 nginx  nginx 4096 May 12 19:30 html
drwxr-x---  2 nginx  nginx 4096 May 12 15:47 logs
drwx------ 12 nobody nginx 4096 May 12 19:30 proxy_temp
drwx------  2 nobody nginx 4096 May 12 15:47 scgi_temp
drwx------  2 nobody nginx 4096 May 12 15:47 uwsgi_temp
```

If I run `sudo chown -R nginx /var/spool/nginx/proxy_temp` it temporarily fixes the problem.

```
[bbigras@nixos:~]$ ps aux | grep nginx
nginx    24991  0.0  0.6  23040  9352 ?        Ss   19:37   0:00 nginx: master process /nix/store/xx2spfxmgzm48x3kx7isba7pqgfbp102-nginx-1.18.0/bin/nginx -c /etc/nginx/nginx.conf -p /var/spool/nginx
nginx    28867  0.0  0.2  23044  4028 ?        S    19:44   0:00 nginx: worker process
```

**Notify maintainers**
@thoughtpolice @raskin @fpletz @globin

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.09pre225264.683c68232e9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87698
