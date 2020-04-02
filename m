From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Thu, 02 Apr 2020 19:07:05 +0000
Message-ID: <56255.c608048848@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-608048848
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the suspicion that this file broke running nginx as root:

When you manually configure `services.nginx.user = "root";`, file uploads fail like this:

```
Apr 02 18:24:33 myhostname nginx[11878]: 2020/04/02 18:24:33 [crit] 11885#11885: *71 open() "/var/spool/nginx/client_body_temp/0000000012" failed (13: Permission denied)
````

Here, the nginx master process `11878` runs as `root` (as configured) and the worker process `11885` runs as `nobody`.

The directory permissions are:

```
# ls -lah /var/spool/nginx/
total 32K
drwxr-x--- 8 root   root 4.0K Apr  2 18:59 .
drwxr-xr-x 3 root   root 4.0K Apr  2 18:04 ..
drwx------ 2 nobody root 4.0K Apr  2 18:22 client_body_temp
drwx------ 2 nobody root 4.0K Apr  2 18:22 fastcgi_temp
drwxr-x--- 2 root   root 4.0K Apr  2 18:22 logs
drwx------ 2 nobody root 4.0K Apr  2 18:22 proxy_temp
drwx------ 2 nobody root 4.0K Apr  2 18:22 scgi_temp
drwx------ 2 nobody root 4.0K Apr  2 18:22 uwsgi_temp
```

Because `/var/spool/nginx/` is `rwxr-x---` (lacks `x` for non-root user/group), the `nobody` user cannot traverse and thus write into the subdirectory it owns (`client_body_temp`).

In other words, it seems like the lines

https://github.com/NixOS/nixpkgs/commit/2a413da57efc4c2009c984c63def8e9060771269#diff-795fa65a7c41a479084de826e4e2e65cR672

```
    systemd.tmpfiles.rules = [
      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
```

do not have the desired effect: Yes, they change the parent directory, but if nginx then drops privileges as it did before, child dirs cannot be written to with the dropped perms.
