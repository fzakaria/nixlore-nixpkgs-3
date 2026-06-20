From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Sat, 20 Jun 2026 18:40:06 +0000
Message-ID: <475318.rc3447287088@nixpkgs.nixlore.dev>
In-Reply-To: <475318.rc3441371663@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.rc3441371663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r3447287088
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260620184006.4sERcM9dG-Yf4piJoY6jScNSHi_eZXA4tGSrrY_JpAQ@z>

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix

In order, the important options are the following:
* `--disable-crashreporter`, can be done with `.override { ... }`,
* `export MOZ_REQUIRE_SIGNING=`, ditto,
* `MOZ_TELEMETRY_REPORTING=`, can only be applied via configuration file or patching like Librewolf does it;

There are others less important like:
* `--disable-dmd`, can be passed via `extraConfiguration`,
* `--disable-geckodriver`, ditto,
* `--enable-jxl`, ditto;

The rest aren't exactly interesting and/or applicable.
