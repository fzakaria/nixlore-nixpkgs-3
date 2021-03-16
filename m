From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP]: initialRamdisk: Use systemd for initrd's /init
Date: Tue, 16 Mar 2021 23:33:50 +0000
Message-ID: <74842.c800681307@nixpkgs.nixlore.dev>
In-Reply-To: <74842@nixpkgs.nixlore.dev>
References: <74842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74842#issuecomment-800681307
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking at

> Switch to fstab and crypttab generators.

The problem here is that we'd need to confiure something like this:
```
systemd.services."systemd-growfs@".restartIfChanged = false;
systemd.services."systemd-growfs@".path = [ config.system.path ];
systemd.services."systemd-makefs@".restartIfChanged = false;
systemd.services."systemd-makefs@".path = [ config.system.path ]
```
… but the unit file we want to override is created [inside the systemd generator](https://github.com/systemd/systemd/blob/47d1cae6cf9f018df5ab4da0ea4e33d1e5121830/src/shared/generator.c#L357).

Currently, the `systemd.services.<name>` logic simply check if the base unit file is already provided (not by Nix), and if so, creates an override unit.

We can't distinguish between this just being an incomplete unit file configuration vs. an override. @adrianparvino, thoughts?
