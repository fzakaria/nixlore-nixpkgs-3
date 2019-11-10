From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 09:14:34 +0000
Message-ID: <73149.rc344480591@nixpkgs.nixlore.dev>
In-Reply-To: <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev> <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#discussion_r344480591
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +      $out/lib/systemd/system/rasdaemon.service
> +    install -D -p -m 0644 misc/ras-mc-ctl.service \
> +      $out/lib/systemd/system/ras-mc-ctl.service
> +  '';
> +
> +  postFixup = ''
> +    # fix dmidecode and modprobe paths
> +    sed -e 's|find_prog ("dmidecode")|"${dmidecode}/bin/dmidecode"|g' \

```suggestion
    substituteInPlace $out/sbin/ras-mc-ctl \
      --replace 'find_prog ("dmidecode")' '${dmidecode}/bin/dmidecode"' \
      --replace 'find_prog ("modprobe")  or exit (1)' '${kmod}/bin/modprobe'
```

`substituteInPlace` prints a warning if the search string isn't found anymore.
