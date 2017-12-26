From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable tp_smapi for old ThinkPads
Date: Tue, 26 Dec 2017 19:46:12 +0000
Message-ID: <33026.c354005973@nixpkgs.nixlore.dev>
In-Reply-To: <33026@nixpkgs.nixlore.dev>
References: <33026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33026#issuecomment-354005973
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit: At the very least it's possible to identify that you are using coreboot, which is roughly the same as libreboot plus some blobs: https://github.com/coreboot/coreboot/blob/1a9035988addfbe89ed708fe3c91bf6cc54befdb/src/drivers/i2c/at24rf08c/lenovo_serials.c#L199

`dmesg | grep DMI` and it will be there. coreboot blobs do not include anything ThinkPad-related, so behavior (and bugs) should be identical to libreboot in this case, including defunct `tp_smapi`.

coreboot version includes git checkout and date so in case if this is ever fixed in future versions of coreboot or libreboot, we could match against any of the two to determine whether to enable `tp_smapi` or not.
