From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service not started
Date: Tue, 18 Oct 2016 22:33:07 +0000
Message-ID: <19409.c254658953@nixpkgs.nixlore.dev>
In-Reply-To: <19409@nixpkgs.nixlore.dev>
References: <19409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19409#issuecomment-254658953
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks better:

```
$ sudo nixos-rebuild switch ...
...
the following new units were started: wpa_supplicant.service
```

BTW, I was unable to copy-and-apply the patch and had to overwrite it by hand. For other testers:

```
$ curl https://github.com/NixOS/nixpkgs/commit/3bd0dce70255.patch | git am
```
