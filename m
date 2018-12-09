From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Sun, 09 Dec 2018 20:00:36 +0000
Message-ID: <51195.c445566583@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-445566583
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to resume work on this approach. It seems to me, that ungoogled-chromium is pretty maintainable (and actively maintained, e.g. we probably could already build current stable with this PR https://github.com/Eloston/ungoogled-chromium/pull/618)

Long term, I'd even consider building Nix' chromium with the ungoogled patch set by default, because I imagine that most people running `chromium` instead of `chrome`, do so, to get rid of google's supervision.

Hopefully the maintenance burden could be reduced to a minimum by integrating `ungoogled-chromium` into the auto-updater script `pkgs/applications/networking/browsers/chromium/update.sh`:
- Fetch the latest git tag from https://github.com/Eloston/ungoogled-chromium/releases
- Get chromium source version from https://github.com/Eloston/ungoogled-chromium/blob/master/version.ini
- Either prefetch, or even parse SHA from https://github.com/Eloston/ungoogled-chromium/blob/3c33f1c35170e21a2adb5b5fb48620f4fccc017b/packaging/archlinux/PKGBUILD.ungoogin#L35

Additionally, `config_bundles` from ungoogled should be reused: https://github.com/Eloston/ungoogled-chromium/blob/3c33f1c35170e21a2adb5b5fb48620f4fccc017b/packaging/archlinux/PKGBUILD.ungoogin#L73-L78
