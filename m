From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add channel-critical tests for all display managers
Date: Fri, 05 Jun 2020 13:04:06 +0000
Message-ID: <25131.c639467107@nixpkgs.nixlore.dev>
In-Reply-To: <25131@nixpkgs.nixlore.dev>
References: <25131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25131#issuecomment-639467107
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Current situation (2020-06-05)

Based on: https://hydra.nixos.org/build/121141339#tabs-constituents

- [:white_check_mark:] SDDM
  - [x] Test
  - [x] Release-critical: `nixos.tests.sddm.default.x86_64-linux`
  - The test uses `autoLogin`, which might not be enough
- [:heavy_check_mark:] LightDM
  - [x] Test
  - [x] Release-critical: `nixos.tests.lightdm.x86_64-linux`
- ~~[ ] SLiM~~: "slim has been removed. Please use a different display-manager"
- [:white_check_mark:] GDM
  - [x] Test
  - [x] Release-critical: `nixos.tests.gnome3{-xorg}.x86_64-linux`
  - There are two tests but both use `autoLogin`, which might not be enough

## Conclusion

Still not perfect but I guess/hope our current tests are sufficient for most cases :)
