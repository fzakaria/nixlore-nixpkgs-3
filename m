From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Mon, 11 Nov 2019 08:36:27 +0000
Message-ID: <67970.c552344553@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-552344553
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with extremely high values, but still got *Too many open files* issues.

```
  # same as /proc/sys/fs/nr_open
  # maybe try also unlimited
  security.pam.loginLimits = [
    { domain = "*"; item = "nofile"; type = "soft"; value = "1073741816"; }
    { domain = "*"; item = "nofile"; type = "hard"; value = "1073741816"; }
  ];
```

`fs.file-max` not set since it's already 9223372036854775807 by default.

I have set that in the container host. I don't think i have to set anything special in the container since i have only 3 services running.

I have to look how the limits are actually for the users that having this issues. Debugging takes a lot of time i don't have right now.
