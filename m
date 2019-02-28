From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-init: add ec2.userData option to copy config only once (closes #41826)
Date: Thu, 28 Feb 2019 14:17:09 +0000
Message-ID: <52945.rc261213136@nixpkgs.nixlore.dev>
In-Reply-To: <52945.patch.0cb721dfa2c6@nixpkgs.nixlore.dev>
References: <52945@nixpkgs.nixlore.dev> <52945.patch.0cb721dfa2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52945#discussion_r261213136
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
> @@ -125,6 +125,15 @@ in {
> [...]
> +      $machine->waitForFile("/etc/nixos/.initialized");
> +      $machine->succeed("sed -i 's/testFile/bestFile/g' /etc/nixos/configuration.nix");
> +      $machine->succeed("nixos rebuild switch");
> +      $machine->waitForFile("/etc/bestFile");
> +      $machine->shutdown;
> +      $machine->start;
> +      $machine->succeed("nixos rebuild switch");
> +      $machine->succeed("cat /etc/bestFile | grep -q 'whoa'");

```suggestion
      $machine->succeed("grep -q 'whoa' /etc/bestFile");
```
