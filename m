From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: Not creating stateDir on nginx systemd service unit restart
Date: Wed, 22 Apr 2020 08:10:34 +0000
Message-ID: <85752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85752
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On (re)start of the Nginx systemd service the `stateDir` is not created if it does not exist.

We noticed this as it broke our (a bit hacky) workflow to clear the Nginx proxy cache which is basically: `sudo rm -rf /var/spool/nginx/ && sudo systemctl restart nginx`

This (aggressive) method was working fine in 19.03 and 19.09 ;)

I am not well versed with tmpfiles.d but assume that the tmpfiles-setup is not executed every time the service starts?

**To Reproduce**
Steps to reproduce the behavior:
1. Configure nginx to use a directory inside of the `stateDir` as proxy cache path like this:
```nix
      appendHttpConfig = ''
        proxy_cache_path /var/spool/nginx/proxycache levels=1:2 keys_zone=mycache:20m max_size=500m use_temp_path=off;
        proxy_cache_key $scheme$host$request_uri$http_accept_language;

        fastcgi_cache_path /var/spool/nginx/fcgicache levels=1:2 keys_zone=fcgicache:20m max_size=500m use_temp_path=off;
        fastcgi_cache_key $scheme$host$request_uri;
      [...]
      };
```
2. Remove the stateDir and restart the nginx service:
`sudo rm -rf /var/spool/nginx/ && sudo systemctl restart nginx`
3. See Nginx fail to start:
```
Apr 22 07:41:46 oi-web01 systemd[1]: Starting Nginx Web Server...
-- Subject: Unit nginx.service has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit nginx.service has begun starting up.
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: nginx: [alert] could not open error log file: open() "/var/spool/nginx/logs/error.log" failed (2: No such file or directory)
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: 2020/04/22 07:41:46 [warn] 1084#1084: could not build optimal types_hash, you should increase either types_hash_max_size: 2048 or types_hash_bucket_size: 64; ignoring types_hash_bucket_size
[.. some logs removed ..]
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: 2020/04/22 07:41:46 [warn] 1084#1084: conflicting server name "www.DOMAIN-REMOVED.de" on 0.0.0.0:80, ignored
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: 2020/04/22 07:41:46 [warn] 1084#1084: conflicting server name "www.DOMAIN-REMOVED.de" on [::]:80, ignored
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: 2020/04/22 07:41:46 [warn] 1084#1084: conflicting server name "www.DOMAIN-REMOVED.de" on 0.0.0.0:443, ignored
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: 2020/04/22 07:41:46 [warn] 1084#1084: conflicting server name "www.DOMAIN-REMOVED.de" on [::]:443, ignored
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: nginx: the configuration file /nix/store/w5jj77nr901gpv3rd22jv8zjdsicw6rx-nginx.conf syntax is ok
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: 2020/04/22 07:41:46 [emerg] 1084#1084: mkdir() "/var/spool/nginx/proxycache" failed (2: No such file or directory)
Apr 22 07:41:46 oi-web01 s86gqdy00743baj5rrx1f85b6hpx9d3c-unit-script-nginx-pre-start[1083]: nginx: configuration file /nix/store/w5jj77nr901gpv3rd22jv8zjdsicw6rx-nginx.conf test failed
Apr 22 07:41:46 oi-web01 systemd[1]: nginx.service: Control process exited, code=exited, status=1/FAILURE
Apr 22 07:41:46 oi-web01 systemd[1]: nginx.service: Failed with result 'exit-code'.
Apr 22 07:41:46 oi-web01 systemd[1]: Failed to start Nginx Web Server.
```
**Expected behavior**
* Nginx starts without an error
  * (re)creation of the stateDir on (re)start when necessary

**Notify maintainers**

@Izorkin
@danbst

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03.1422.1e90c46c2d9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1422.1e90c46c2d9"`
 - channels(helmich): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85752
