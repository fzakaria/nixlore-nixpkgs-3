From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pitivi: 0.95 -> 0.96 (fixes startup error)
Date: Sun, 24 Jul 2016 11:21:29 +0000
Message-ID: <17228.c234771795@nixpkgs.nixlore.dev>
In-Reply-To: <17228@nixpkgs.nixlore.dev>
References: <17228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17228#issuecomment-234771795
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think it simply fails to find its own .gep files. It iterates over

```
ENCODING_FORMAT_PRORES = "prores-opus-in-matroska.gep"
ENCODING_FORMAT_JPEG = "jpeg-opus-in-matroska.gep"
```

without success. But the files are here:

```
$ find /nix/store/2nyz111bdhadwwlh67cp2r7wy6dp71b5-pitivi-0.96/ -name "*.gep"
/nix/store/2nyz111bdhadwwlh67cp2r7wy6dp71b5-pitivi-0.96/share/pitivi/gstpresets/jpeg-opus-in-matroska.gep
/nix/store/2nyz111bdhadwwlh67cp2r7wy6dp71b5-pitivi-0.96/share/pitivi/gstpresets/jpeg-flac-in-matroska.gep
/nix/store/2nyz111bdhadwwlh67cp2r7wy6dp71b5-pitivi-0.96/share/pitivi/gstpresets/prores-flac-in-matroska.gep
/nix/store/2nyz111bdhadwwlh67cp2r7wy6dp71b5-pitivi-0.96/share/pitivi/gstpresets/prores-opus-in-matroska.gep
```
