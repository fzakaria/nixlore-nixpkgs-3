From: "ttonelli" <ttonelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] facetimehd: PCIe webcam support for Macbooks
Date: Thu, 04 Feb 2016 02:20:03 +0000
Message-ID: <12038.c179579099@nixpkgs.nixlore.dev>
In-Reply-To: <12038@nixpkgs.nixlore.dev>
References: <12038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12038#issuecomment-179579099
X-GitHub-Login: ttonelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this works on my MacBook Pro 11,3 running kernel 4.4. I just had to blacklist the bdc_pci module to avoid having it take the webcam. The config was basically:

```
boot.blacklistedKernelModules = ["bdc_pci"];    // among other blacklisted modules...
hardware.facetimehd.enable = true;
```

Finally can have hangouts without an external webcam! Thanks @womfoo for the expression and @rbvermaa for calling my attention that this was finally available!
