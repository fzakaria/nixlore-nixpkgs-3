From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roccat Ryos Keyboard not Working During Early Boot
Date: Sun, 02 Apr 2017 10:02:21 +0000
Message-ID: <24557.c290976517@nixpkgs.nixlore.dev>
In-Reply-To: <24557@nixpkgs.nixlore.dev>
References: <24557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24557#issuecomment-290976517
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they do:

````
$ modinfo result/lib/modules/4.10.8/kernel/drivers/hid/hid-roccat-ryos.ko.xz
...
alias:          hid:b0003g*v00001E7Dp00003232
alias:          hid:b0003g*v00001E7Dp000031CE
alias:          hid:b0003g*v00001E7Dp00003138
````

I haven't looked up the specific format, but `b0003` probably stands for USB and the `v00001E7D` and `p00003232` stand for the USB ids.

The Source Is The Documentation(tm): https://github.com/torvalds/linux/blob/master/scripts/mod/file2alias.c
