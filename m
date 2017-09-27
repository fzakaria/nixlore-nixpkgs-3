From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel iwlwifi stopped working with kernel 4.13
Date: Wed, 27 Sep 2017 15:12:12 +0000
Message-ID: <29806.c332554609@nixpkgs.nixlore.dev>
In-Reply-To: <29806@nixpkgs.nixlore.dev>
References: <29806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29806#issuecomment-332554609
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why firmware loading fails for you as we have the following firmware files in `firmwareLinuxNonfree`:

```
iwlwifi-8265-21.ucode
iwlwifi-8265-22.ucode
iwlwifi-8265-27.ucode
iwlwifi-8265-31.ucode
```

The revision 27 seems to be loaded by 4.12. There aren't any updates for iwlwifi-8265 in neither linux-firmware nor iwlwifi's linux-firmware. :cry:
