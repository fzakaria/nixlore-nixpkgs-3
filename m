From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Tue, 05 Nov 2019 17:27:42 +0000
Message-ID: <67970.c549926085@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-549926085
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boxofrox thanks for the analysis!

>You might be able to adjust the max file limit with the boot.kernel.sysctl nixos option.

Yes, that's easily possible with:

```
  boot.kernel.sysctl = {
    "fs.file-max" = 2097152;
  };
```

but the default is already pretty high:

```
[davidak@ethmoid:~]$ cat /proc/sys/fs/file-max
9223372036854775807
```

I tried to raise the open file limits per user in the past, but it didn't solve the problem then.

```
  security.pam.loginLimits = [
    { domain = "*"; item = "nofile"; type = "soft"; value = "8192"; }
    { domain = "*"; item = "nofile"; type = "hard"; value = "8192"; }
  ];
```

I will debug this further.
