From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nginx master process as root no longer works correctly
Date: Wed, 08 Apr 2020 19:32:09 +0000
Message-ID: <84391.c611149647@nixpkgs.nixlore.dev>
In-Reply-To: <84391@nixpkgs.nixlore.dev>
References: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391#issuecomment-611149647
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 are you able to test this configuration out and report back:
```
services.nginx.user = "nginx"; # the default
services.nginx.group = "nginx"; # the default
systemd.services.ngnix.serviceConfig.User = lib.mkForce "root";
systemd.services.ngnix.serviceConfig.Group = lib.mkForce "root";
```

Please take special consideration to look over your `logs` directory (under `${stateDir}`) and the permissions there. I'm not familiar on what user/group permissions the `nginx` process assigns to log files when it runs with `root` as the master process... possibly a minor tweak to the `tmpfiles` will be required, but let me know what happens with your test.

If this works we need to simply add documentation on how to run with `root` as the master process, as I have explained above.
