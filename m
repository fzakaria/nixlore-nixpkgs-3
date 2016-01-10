From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Sun, 10 Jan 2016 11:40:13 +0000
Message-ID: <1083.c170337534@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-170337534
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce:

```
$ systemctl list-unit-files
UNIT FILE                                   STATE 
dev-hugepages.mount                         bad   
dev-mqueue.mount                            bad   
proc-sys-fs-binfmt_misc.mount               bad   
sys-fs-fuse-connections.mount               bad
[...]

$ systemctl --user list-unit-files
UNIT FILE            STATE 
emacs.service        bad   
offlineimap.service  static
ssh-agent.service    masked
systemd-exit.service static
basic.target         static
default.target       static
[...]
```

I just find it strange that nearly all units are marked as `bad`
