From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 03:27:31 +0000
Message-ID: <22241.c278219069@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278219069
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninegua Well that's not good.  I tested with a bunch of different kernels and I never had a panic.  Do you have any kernel related things in your config?

I have:

```
boot.kernelPackages = pkgs.linuxPackages_latest;
```

Which should use 4.9.something.  However, I don't think the module even compiles against 4.4 (the default last time I checked).

Were you using amdgpu-pro before this update?
