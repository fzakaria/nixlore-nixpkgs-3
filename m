From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9332cdw: init at 1.1.3-0/1.1.4-0
Date: Sun, 31 May 2020 14:25:39 +0000
Message-ID: <88914.rc432952421@nixpkgs.nixlore.dev>
In-Reply-To: <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
References: <88914@nixpkgs.nixlore.dev> <88914.patch.71d26e490962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88914#discussion_r432952421
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfc9332cdw/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +      cp brcupsconfig/brcupsconfpt1 $out/${relpath_wrapper}
> +      cp cupswrapper/cupswrapper${model} $out/${relpath_wrapper}
> +      cp PPD/brother_${model}_printer_en.ppd $out/${relpath_wrapper}
> +
> +      # configure permissions
> +      chmod 755 $out/${relpath_wrapper}/brcupsconfpt1
> +      chmod 755 $out/${relpath_wrapper}/cupswrapper${model}
> +      chmod 644 $out/${relpath_wrapper}/brother_${model}_printer_en.ppd

you can use `install -m …` to copy these over while specifying the chmod.
There's also `-D`, which you might be able to use to create the directories in first place.
