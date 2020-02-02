From: "gcoakes" <gcoakes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Sun, 02 Feb 2020 21:24:03 +0000
Message-ID: <66406.c581178863@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-581178863
X-GitHub-Login: gcoakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luis-Hebendanz, not with `swapDevices.*.encrypted`. Using the settings I described above, my system properly used it as an ecrypted swap device, but it seems to try to decrypt it too late in the boot process to be used for the resume device. Instead I ended up using this [workaround](https://gitlab.com/gcoakes/nixsystem/commit/ac1049106b38824be90548639acac9e1d4495fe4). I suspect there is a bug in `swapDevices.*.encrypted`.
