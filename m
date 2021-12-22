From: "akaihola" <akaihola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Wed, 22 Dec 2021 07:30:51 +0000
Message-ID: <18041.rc773657791@nixpkgs.nixlore.dev>
In-Reply-To: <18041.patch.bc493ccfcc9e@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev> <18041.patch.bc493ccfcc9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#discussion_r773657791
X-GitHub-Login: akaihola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    services.udev.extraRules = ''
> +      ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="17e9", ATTR{bNumInterfaces}=="*5", TAG+="uaccess"
> +    '';
> +
> +    powerManagement.powerDownCommands = ''
> +      #flush any bytes in pipe
> +      while read -n 1 -t 1 SUSPEND_RESULT < /tmp/PmMessagesPort_out; do : ; done;

This line prevents my laptop from going into suspend when there are no DisplayLink devices connected.
