From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Thu, 15 Mar 2018 18:29:03 +0000
Message-ID: <36893.c373478126@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373478126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole `gnome3` attribute set now builds.

There is a problem with `nix-build nixos/release.nix -A  tests.gnome3.x86_64-linux`:

```
Adding rules for package /nix/store/vzsqldv5jpqfzak40k0wv0ngrn3zvy9r-gnome-settings-daemon-3.28.0
Copying /nix/store/vzsqldv5jpqfzak40k0wv0ngrn3zvy9r-gnome-settings-daemon-3.28.0/lib/udev/rules.d/rules.d to /nix/store/5i92i90fbrznb75a1xawkf2r8clnhyah-udev-rules/rules.d
cat: /nix/store/vzsqldv5jpqfzak40k0wv0ngrn3zvy9r-gnome-settings-daemon-3.28.0/lib/udev/rules.d/rules.d: Is a directory
builder for '/nix/store/jiqc7pcz8s015b28rr5y2xg09j6yq3sr-udev-rules.drv' failed with exit code 1
cannot build derivation '/nix/store/d55dwdjv2zwdkhaqvv44xy8h8m5x6lan-etc.drv': 1 dependencies couldn't be built
```

We will need something like 86789dc. **Edit:** Never mind I used wrong path.
