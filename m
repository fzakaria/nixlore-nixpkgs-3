From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 10 Dec 2018 22:17:03 +0000
Message-ID: <39386.c445995442@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-445995442
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked! Thanks a lot, I finally have my firmware updated now.

For reference I added this overlay:
```
self: super:
{
  efivar = super.efivar.overrideDerivation (finalAttrs: rec {
    version = "37";
    src = super.fetchFromGitHub {
      owner = "rhinstaller";
      repo = "efivar";
      rev = version;
      sha256 = "1z2dw5x74wgvqgd8jvibfff0qhwkc53kxg54v12pzymyibagwf09";
      # date = 2018-12-05T11:17:42-05:00;
    };
  });
}
```
