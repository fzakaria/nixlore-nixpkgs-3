From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11: Vulkan functionality is broken in nixos-unstable channel
Date: Tue, 03 Sep 2019 10:22:34 +0000
Message-ID: <67997.c527398979@nixpkgs.nixlore.dev>
In-Reply-To: <67997@nixpkgs.nixlore.dev>
References: <67997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67997#issuecomment-527398979
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, I'm not sure.
I worked around assertion error using local overlay with
```
  vulkan-tools = super.vulkan-tools.overrideAttrs (oldAttrs: rec {
    version = "1.1.114.0";
  });
  vulkan-headers = super.vulkan-headers.overrideAttrs (oldAttrs: rec {
    version = "1.1.114.0";
  });
```

I'm thinking it may be caused by nvidia driver update at https://github.com/NixOS/nixpkgs/commit/4b67e77e1596c0e3bccedf408c6674054a6b302d

Will try to downgrade driver, rebuild system and verify this.
