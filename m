From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing grub1 installer tests block channel update
Date: Wed, 17 Jun 2015 13:51:47 +0000
Message-ID: <8355.c112808741@nixpkgs.nixlore.dev>
In-Reply-To: <8355@nixpkgs.nixlore.dev>
References: <8355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8355#issuecomment-112808741
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually also broke something in the GRUB 1 test, but that's fixed now (f93d842). Now it's failing again on @wkennington's changes:

```
machine# finalising the installation...
machine# updating GRUB 1 menu...
machine# installing the GRUB 1 boot loader on /dev/sda...
machine# Unrecognized option `--boot-directory=/boot'
machine# Usage: grub-install [OPTION] install_device
```

Note that GRUB 1 is still pretty important because e.g. EC2 deployments require it. So we shouldn't disable the test. It's probably better to revert fd5b273e82cf7e78a94479730cf1f51d3a19c637 and subsequent changes at this point.
