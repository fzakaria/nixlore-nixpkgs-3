From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Wed, 15 Apr 2020 00:00:35 +0000
Message-ID: <85229.c613739580@nixpkgs.nixlore.dev>
In-Reply-To: <85229@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#issuecomment-613739580
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested with `propagatedBuildInputs` and with `propagatedUserEnvPkgs` in a VM configured with the `startx` display manager and the `fluxbox` window manager. I have listed the files in `/run/current-system/sw/share/icons`. I have also looked at the themes with the application `lxappearance`. The only theme explicitly installed was `papirus-maia-icon-theme` (using `environment.systemPackages`).

Only with `propagatedUserEnvPkgs` the parent themes were made available automatically.

The following screenshots illustrates the results.

With `propagatedBuildInputs`:

![Screenshot_2020-04-14_20-47-56](https://user-images.githubusercontent.com/1217934/79284985-90547300-7e92-11ea-8941-b8200cbc7130.png)


With `propagatedUserEnvPkgs`:

![Screenshot_2020-04-14_20-51-47](https://user-images.githubusercontent.com/1217934/79284979-8a5e9200-7e92-11ea-84e6-8b66e2c92956.png)

I think this is conclusive.
