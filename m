From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Mon, 18 Dec 2017 00:06:38 +0000
Message-ID: <32651.c352297252@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352297252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej That happens when an application tries to load some setting and there are literally [no GSettings schemas available](https://github.com/GNOME/glib/blob/3d4fb44653e4f0d03f8518105d931e1d0a859a4c/gio/gsettings.c#L585). You could try adding some random dependency like `gnome3.mutter` to see a better error `Settings schema 'foo' is not installed`, but in this case, the schemas seem to be already present (passed by the `wrapGAppsHook`):

```shell
cat $(nix-build -A solvespace2x)/bin/solvespace | grep schemas
export XDG_DATA_DIRS='/nix/store/yjbhjcrcawhmm0lqqqr7807b8m6wfwp6-gtk+3-3.22.26/share/gsettings-schemas/gtk+3-3.22.26'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```

The error should not be there.
