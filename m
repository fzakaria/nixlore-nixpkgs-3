From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Sun, 11 Oct 2015 21:45:49 +0000
Message-ID: <10261.c147249035@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-147249035
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found out what the problem is. Calling `ls -la /proc/1/exe` gives me:

```
lrwxrwxrwx 1 root root 0 Oct 11 23:35 /proc/1/exe -> /nmvg33m7xsd687wh6figf5hgiw1bj2qc-systemd-217/lib/systemd/systemd
```

The prefix `/nix/store` is missing. I will try to find the cause of why this goes wrong. One potential cause might be that my `/nix/store` directory is a mounted BTRFS volume `/nix-store`.
