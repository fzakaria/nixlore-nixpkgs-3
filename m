From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5 should support the kernel keyring
Date: Fri, 13 Jul 2018 21:05:07 +0000
Message-ID: <43289.c404953859@nixpkgs.nixlore.dev>
In-Reply-To: <43289@nixpkgs.nixlore.dev>
References: <43289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43289#issuecomment-404953859
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh cool, thanks! I wonder if I should do that on this side though? Something like this:

```
    ++ optionals (stdenv.hostPlatform.isLinux) [ (keyutils.override { fetchurl = fetchurlBoot; }) ]
```
