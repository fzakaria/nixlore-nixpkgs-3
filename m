From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 09:30:18 +0000
Message-ID: <73149.rc344481422@nixpkgs.nixlore.dev>
In-Reply-To: <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev> <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#discussion_r344481422
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    # patch in LOCALE_ARCHIVE into systemd service
> +    s='Environment="LOCALE_ARCHIVE=${glibcLocales}\/lib\/locale\/locale-archive"'
> +    sed -e '/\[Service\]/a '"$s" \
> +      -i $out/lib/systemd/system/ras-mc-ctl.service
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''

```suggestion
    description = "A Reliability, Availability and Serviceability (RAS) logging tool using EDAC kernel tracing events"
```

I can't find the styleguide right now, but `description` should be short and more of this style.
You can put a longer description in `longDescription`. Maybe the one from [GitHub](https://github.com/mchehab/rasdaemon):
> Rasdaemon is a RAS (Reliability, Availability and Serviceability) logging tool. It records memory errors, using the EDAC tracing events. EDAC is a Linux kernel subsystem with handles detection of ECC errors from memory controllers for most chipsets on i386 and x86_64 architectures. EDAC drivers for other architectures like arm also exists.
