From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Fri, 18 Sep 2020 15:44:09 +0000
Message-ID: <71689.c694942689@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-694942689
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, nothing works.

Problems you'll encounter (roughly) in order:

1. `mozillaPlatform.x86_64-darwin = "mac";`
2. alsa, glibc and systemd aren't available on darwin of course, mac probably binaries don't need them though
3. The updater needs xidel to fetch the newest version which we don't package for darwin (it's some crufty package on sourceforge we fetch the binaries for, a mac version exists ...in a zip file ...in some evernote notebook)
4. Patching the xidel drv to use the zip is easy enough but doesn't work and fetches version `""`.
5. after you remove xidel and hard-code the version to $currentFFVerHere, you'll find out that Mozilla's key server is down permanently
5. after you've replaced the keyserver with key.openpgp.org, you'll find that gpg doesn't want to work properly on darwin
6. after disabling gpg verification and adding mac to the arches for loop, you'll find that it just skips mac
7. after extending the `grep` regex magic to accomodate for a completely different naming scheme and capitalisation for mac binaries (thanks Mozilla), you'll find that, because it's `Firefox $ver` instead of `firefox-$ver` now, the arcane `sed` scrolls produce source URLs only up to `*/Firefox` because there's a space behind it.
8. after giving up on the update script you'll find that the space in the URL prevents you from `nix-prefetch-url`ing it
9. replacing ` ` with `%20` works but it can't save the downloaded file because you can't use `%` in a file name
10. (ノಠ益ಠ)ノ彡┻━┻
