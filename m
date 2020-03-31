From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Tue, 31 Mar 2020 00:35:52 +0000
Message-ID: <83551.c606326068@nixpkgs.nixlore.dev>
In-Reply-To: <83551@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#issuecomment-606326068
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this part of the standard is mostly ignored or Joliet/Rockridge relaxes the constraint but it seems minority of the ISOs found in [osinfo-db](https://gitlab.com/libosinfo/osinfo-db/-/tree/master/data/os) conform:
```
$ ack -ch "<volume-id>.*</volume-id>"
2721
ack -ch "<volume-id>[A-Z0-9_]*</volume-id>"
188
```
(Ok, the content of the tag can be regex, but still only a minority are actual `strD`.)

Also from `man xorriso`:
>        -volid text
>              Specify the volume ID, which most operating systems will consider to be the volume name of the image or medium.
>              xorriso accepts any text up to 32 characters, but according to rarely obeyed specs stricter rules apply:
>              ECMA-119 demands ASCII characters out of [A-Z0-9_]. Like:
>                "IMAGE_23"
>              Joliet allows 16 UCS-2 characters. Like:
>                "Windows name"
>              Be aware that the volume id might get used automatically as the name of the mount point when the medium is inserted into a playful computer system.
