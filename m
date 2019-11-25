From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.iso_minimal has a nondeterministic disk guid
Date: Mon, 25 Nov 2019 08:05:43 +0000
Message-ID: <74047.c558038583@nixpkgs.nixlore.dev>
In-Reply-To: <74047@nixpkgs.nixlore.dev>
References: <74047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74047#issuecomment-558038583
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by copying the ISO built without that flag to an USB disk, and booting my laptop with the "UEFI: USB disk" selected in the boot priorities. That worked fine.

I'll try to prepare a PR that makes the GPT disk GUID static (based on the derivation hash or `SOURCE_DATE_EPOCH`) and skips the `--uefi`. (though not sure when I'll get to it, if someone wants to beat me to it, feel free ;) )
