From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox host extension broken on NixOS 18.09
Date: Sun, 14 Oct 2018 06:52:12 +0000
Message-ID: <48202.c429601416@nixpkgs.nixlore.dev>
In-Reply-To: <48202@nixpkgs.nixlore.dev>
References: <48202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48202#issuecomment-429601416
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this changed in NixOS 18.09, in a way that no longer requires downloading the extension pack manually (at least I had to do so before). Try these configuration settings:

```nix
{
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  nixpkgs.config.allowUnfree = true;
}
```
