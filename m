From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Allow setting the boot root explicitly
Date: Wed, 30 Apr 2014 20:26:18 +0000
Message-ID: <2456.c41845914@nixpkgs.nixlore.dev>
In-Reply-To: <2456@nixpkgs.nixlore.dev>
References: <2456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41845914
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, isn't install-grub.pl supposed to discover this automatically already?

```
my $bootRoot = "/boot";
if (stat("/")->dev != stat("/boot")->dev) {
    $bootRoot = "";
    $copyKernels = 1;
} elsif (stat("/boot")->dev != stat("/nix/store")->dev) {
    $copyKernels = 1;
}
```
