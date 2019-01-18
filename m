From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: bs=1000000 for dd args
Date: Fri, 18 Jan 2019 18:41:32 +0000
Message-ID: <54280.rc249145729@nixpkgs.nixlore.dev>
In-Reply-To: <54280.rc249121776@nixpkgs.nixlore.dev>
References: <54280@nixpkgs.nixlore.dev> <54280.rc249121776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54280#discussion_r249145729
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.xml b/nixos/doc/manual/installation/installing-usb.xml
> @@ -23,7 +23,7 @@ $ diskutil list
>  [..]
>  $ diskutil unmountDisk diskN
>  Unmount of all volumes on diskN was successful
> -$ sudo dd bs=1m if=nix.iso of=/dev/rdiskN
> +$ sudo dd bs=1000000 if=nix.iso of=/dev/rdiskN

darwin dd supports 1m but some users will have coreutils dd installed through Nixpkgs. I don't think there's really a way to support both without just avoiding the "M" part altogether.
