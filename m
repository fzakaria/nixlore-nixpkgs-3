From: "qezz" <qezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Mon, 11 Oct 2021 21:03:36 +0000
Message-ID: <23926.c940438117@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-940438117
X-GitHub-Login: qezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, after about a year ignoring the kernel upgrades, today I decided to upgrade the system no matter what.

My `/boot` partition is 95mb, but it's not enough for an upgrade because of dualboot with Windows. NixOS and Windows take about 75mb of space, implying there is only one kernel under `/boot/EFI/nixos/`. The remaining 20mb are not enough to do an upgrade.

As I figured out, during the `switch --upgrade` nixos is building the current configuration, and places the current kernel under the `/boot`. Hence, deleting the existing kernel is not an option, it will come up within the upgrade.

I was able to temporary move several Microsoft fonts from the `/boot/EFI/Microsoft/Boot/Fonts/` to a temporary folder (outside of the `/boot`), and upgrade the system.

If you are as lucky as I am (so you have the Windows in dualboot), you can try to do the same. In my case, the kernel upgrade took about 30MB of space in boot. **The following steps are provided "as-is", and I'm not liable for any consequences.**

0. Take a look at the `/boot` and `/boot/EFI/Microsoft/Boot/Fonts/` and figure out how much space you need to free
1. Back up MS fonts in any way you like. I used:
```
mkdir ~/tmp/MicrosoftFonts/
cp -r /boot/EFI/Microsoft/Boot/Fonts ~/tmp/MicrosoftFonts/
```
2. **Manually** remove some fonts
```
sudo rm /boot/EFI/Microsoft/Boot/Fonts/<FONTNAME>.ttf
```
In my case, it was enough to remove these fonts: `chs_boot.ttf cht_boot.ttf jpn_boot.ttf kor_boot.ttf`
3. Upgrade the system with
```
sudo nixos-rebuild switch --upgrade
```
4. Delete the old generations, so the old kernel could be deleted from `/boot/EFI/nixos/`. You should see 2 generations with: `nix-env --list-generations`. To remove, use probably something like: `nix-env --delete-generations old`
5. Reuild the boot to remove the kernel
```
sudo nixos-rebuild boot
```
5. Make sure there's one generation: `nix-env --list-generations`
6. Make sure there's one kernel in `/boot`
7. Bring the fonts back to the `/boot/EFI/Microsoft/Boot/Fonts` directory.
8. Reboot and check that **both** nixos and windows are able to boot.

You'll probably face the same issue next time the kernel is updated. Still, I hope these steps will help someone.
