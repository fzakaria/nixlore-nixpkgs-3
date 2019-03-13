From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to add options for configuring the IO scheduler for NixOS
Date: Wed, 13 Mar 2019 17:04:17 +0000
Message-ID: <57577.c472515019@nixpkgs.nixlore.dev>
In-Reply-To: <57577@nixpkgs.nixlore.dev>
References: <57577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57577#issuecomment-472515019
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper way to do this is to use udev.

For example, this is in my configuration:

```nix
  services.udev.extraRules = ''
    ACTION=="add|change", KERNEL=="[sv]d[a-z]", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="bfq"
  '';
```
