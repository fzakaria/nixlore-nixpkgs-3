From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx -t -c: default configuration configured to write to read-only fs
Date: Sun, 27 Sep 2020 13:35:56 +0000
Message-ID: <34378.c699636574@nixpkgs.nixlore.dev>
In-Reply-To: <34378@nixpkgs.nixlore.dev>
References: <34378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34378#issuecomment-699636574
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a19800fb48b52079c55d88c9f6137f58e8d97918, nginx has been configured with explicitly set `http-log-path`, `htt-error-log-path` etc, which default to `/var/log/nginx/….log`.

This seems to be mostly consistent with "out-of-the-box behaviour" on other distributions.

Of course, this folder needs to be writable by the user executing nginx, and most of the time, you'd want to pass a custom configuration file to nginx anyways, but the defaults should be sane:

```
$(nix-build -A nginx)/bin/nginx -T
nginx: [alert] could not open error log file: open() "/var/log/nginx/error.log" failed (2: No such file or directory)
nginx: the configuration file /nix/store/hd9ds94kq4d80qlrylqs3dhw1rlr6xlp-nginx-1.18.0/conf/nginx.conf syntax is ok
2020/09/27 15:33:44 [emerg] 29921#29921: open() "/var/log/nginx/nginx.pid" failed (2: No such file or directory)
nginx: configuration file /nix/store/hd9ds94kq4d80qlrylqs3dhw1rlr6xlp-nginx-1.18.0/conf/nginx.conf test failed
```

Closing this issue.
