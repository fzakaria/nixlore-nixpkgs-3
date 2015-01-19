From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service improvements
Date: Mon, 19 Jan 2015 15:53:19 +0000
Message-ID: <5846.c70515626@nixpkgs.nixlore.dev>
In-Reply-To: <5846@nixpkgs.nixlore.dev>
References: <5846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5846#issuecomment-70515626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman it's not good as it will throw `start request repeated too quickly for nginx.service`

see as below, just tried:

```
[root@www:~/nixpkgs]# journalctl -b  |grep -v 'rejected connection' |tail -500 |egrep "emerg|nginx.service"
Jan 19 16:51:15 www nginx[22347]: nginx: [emerg] unknown directive "blablabla" in /nix/store/hash-nginx.conf:24
Jan 19 16:51:15 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 19 16:51:15 www systemd[1]: Unit nginx.service entered failed state.
Jan 19 16:51:15 www systemd[1]: nginx.service failed.
Jan 19 16:51:16 www systemd[1]: nginx.service holdoff time over, scheduling restart.
Jan 19 16:51:16 www nginx[22366]: nginx: [emerg] unknown directive "blablabla" in /nix/store/hash-nginx.conf:24
Jan 19 16:51:16 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 19 16:51:16 www systemd[1]: Unit nginx.service entered failed state.
Jan 19 16:51:16 www systemd[1]: nginx.service failed.
Jan 19 16:51:17 www systemd[1]: nginx.service holdoff time over, scheduling restart.
Jan 19 16:51:17 www nginx[22376]: nginx: [emerg] unknown directive "blablabla" in /nix/store/hash-nginx.conf:24
Jan 19 16:51:17 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 19 16:51:17 www systemd[1]: Unit nginx.service entered failed state.
Jan 19 16:51:17 www systemd[1]: nginx.service failed.
Jan 19 16:51:19 www systemd[1]: nginx.service holdoff time over, scheduling restart.
Jan 19 16:51:19 www nginx[22384]: nginx: [emerg] unknown directive "blablabla" in /nix/store/hash-nginx.conf:24
Jan 19 16:51:19 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 19 16:51:19 www systemd[1]: Unit nginx.service entered failed state.
Jan 19 16:51:19 www systemd[1]: nginx.service failed.
Jan 19 16:51:20 www systemd[1]: nginx.service holdoff time over, scheduling restart.
Jan 19 16:51:20 www nginx[22392]: nginx: [emerg] unknown directive "blablabla" in /nix/store/hash-nginx.conf:24
Jan 19 16:51:20 www systemd[1]: nginx.service: main process exited, code=exited, status=1/FAILURE
Jan 19 16:51:20 www systemd[1]: Unit nginx.service entered failed state.
Jan 19 16:51:20 www systemd[1]: nginx.service failed.
Jan 19 16:51:21 www systemd[1]: nginx.service holdoff time over, scheduling restart.
Jan 19 16:51:21 www systemd[1]: start request repeated too quickly for nginx.service
Jan 19 16:51:21 www systemd[1]: Unit nginx.service entered failed state.
Jan 19 16:51:21 www systemd[1]: nginx.service failed.
```

5 times tried to restart and gave up with `start request repeated too quickly for nginx.service`
