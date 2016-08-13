From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC tries to link against wrong kernel
Date: Sat, 13 Aug 2016 09:32:27 +0000
Message-ID: <17683.c239612115@nixpkgs.nixlore.dev>
In-Reply-To: <17683@nixpkgs.nixlore.dev>
References: <17683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17683#issuecomment-239612115
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unfamiliar with BCC but kernel modules are usually enabled in /etc/nixos/(hardware-)configuration.nix

i.e.

```
  boot.kernelModules = [ "wl" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
```

If BCC does not come with modules (didn't notice one), then sticking `config.boot.kernelPackages.bcc` in `environment.systemPackages` might be enough.

cc @ragnard
