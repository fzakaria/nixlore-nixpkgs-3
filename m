From: "landm" <landm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Thu, 20 Aug 2020 09:58:38 +0000
Message-ID: <7132.c677502107@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-677502107
X-GitHub-Login: landm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is still running into this issue, the workaround is to edit the grub command prior to boot (press e while highlighting the default selection), or edit grub.cfg in the ISO. Change:
`root=LABEL=nixos-minimal-XX.XX-x86_64`
to
`root=LABEL=NIXOS_ISO`
