From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: 2.4.3 -> 2.4.4
Date: Mon, 07 May 2018 19:25:30 +0000
Message-ID: <40133.c387175308@nixpkgs.nixlore.dev>
In-Reply-To: <40133@nixpkgs.nixlore.dev>
References: <40133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40133#issuecomment-387175308
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is missing a runtime dependency on `jre`: 

```
$ ./graylogctl 
which: no java in (/home/xxx/bin:/home/xxx/bin:/run/wrappers/bin:/etc/profiles/per-user/xxx/bin:/home/xxx/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
```

Apparently `graylogctl` needs a wrapper with `JAVA_HOME` set to `${jre}`.
