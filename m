From: "kageurufu" <kageurufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot sets efivar LoaderEntryDefault, which overrides default in /boot/loader/loader.conf
Date: Mon, 28 Aug 2017 22:27:18 +0000
Message-ID: <28445.c325501051@nixpkgs.nixlore.dev>
In-Reply-To: <28445@nixpkgs.nixlore.dev>
References: <28445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28445#issuecomment-325501051
X-GitHub-Login: kageurufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check by inspecting /sys/firmware/efi/efivars, you should be able to `cat /sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f` to see what is set as default

You can unset this altogether with

```bash
$ sudo chattr -i /sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f
$ sudo rm /sys/firmware/efi/efivars/LoaderEntryDefault-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f
```

I'm working on a patch for the first fix I listed above, which I find to be the "better" solution
