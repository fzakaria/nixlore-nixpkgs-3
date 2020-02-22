From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel panics / data corruption after nixos rebuild 16th feb?
Date: Sat, 22 Feb 2020 12:32:31 +0000
Message-ID: <80796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80796
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing a `nix-channel --update`, and `nixos-rebuild switch` on the 16th Feb 2020, after rebooting my system either hanged, or ended up getting very strange errors - when I managed to get output from dmesg it mentioned something about certain programs having a 'bad page stat' - as well as kernel panics in the initial boot sequence.

And I even started getting errors with the filesystem- which I had to repair with `fsck` (I couldn't even boot successfully into a previous generation)...

I tried another update + rebuild last night - which resulted in similar issues.

Here is the dmesg output from the build I tried yesterday: https://gist.github.com/chrissound/3ed5478c9b52dd2ad9fe830426e420d9

Not sure what other info I could provide. Possibly that I'm running an AMD Ryzen 3600? I've noticed some kernel type errors with the ryzen cpus in the past.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![IMG_20200222_002523](https://user-images.githubusercontent.com/1499652/75092324-49bb5a00-556e-11ea-85e9-19368c239ddb.jpg)
![IMG_20200216_164609](https://user-images.githubusercontent.com/1499652/75092327-4b851d80-556e-11ea-9a7f-f0f3bb0fb00f.jpg)
![IMG_20200216_164614](https://user-images.githubusercontent.com/1499652/75092328-4cb64a80-556e-11ea-831a-43ed16d80914.jpg)


The channel manifest which was used for the `nixos-rebuild` (to my understanding):
```
cat /nix/var/nix/profiles/per-user/root/channels-47-link/manifest.nix
[ { meta = { }; name = "nixos-19.09.2079.8731aaaf8b3"; out = { outPath = "/nix/store/fk3lgfvfg9hb2k4plyv3mfgw87hfpvbh-nixos-19.09.2079.8731aaaf8b3"; }; outPath = "/nix/store/fk3lgfvfg9hb2k4plyv3mfgw87hfpvbh-nixos-19.09.2079.8731aaaf8b3"; outputs = [ "out" ]; system = "x86_64-linux"; type = "derivation"; } { meta = { }; name = "unstable-20.09pre213040.f77e057cda6"; out = { outPath = "/nix/store/s6m99lciwijaa9qhngfm1p1r98wi3dfs-unstable-20.09pre213040.f77e057cda6"; }; outPath = "/nix/store/s6m99lciwijaa9qhngfm1p1r98wi3dfs-unstable-20.09pre213040.f77e057cda6"; outputs = [ "out" ]; system = "x86_64-linux"; type = "derivation"; } ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80796
