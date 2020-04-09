From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] virtualbox: 6.0.14 -> 6.1.4
Date: Thu, 09 Apr 2020 20:57:00 +0000
Message-ID: <82693.c611748641@nixpkgs.nixlore.dev>
In-Reply-To: <82693@nixpkgs.nixlore.dev>
References: <82693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82693#issuecomment-611748641
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround:

1. Set graphics adapter to VMSVGA in virtual machine settings
2. Force driver to VMware in configuration.nix with `xserver.videoDrivers = lib.mkOverride 10 [ "vmware" ];`
3. Disable Kscreen2 in background services of KDE settings

With this configuration everything seems to work smoothly on 6.1.4, at least video wise, I'm not sure about other guest additions functions
