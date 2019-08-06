From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Tue, 06 Aug 2019 08:03:27 +0000
Message-ID: <65223.c518557566@nixpkgs.nixlore.dev>
In-Reply-To: <65223@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#issuecomment-518557566
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/libexec/utsushi/get-text-orientation` is likely to be causing this failure. While this doesn't fix the root cause of the issue (i.e. why first argument to `get-text-orientation` still assumes ImageMagick `convert` is on `$PATH`), this should help:

```
  postFixup = ''
    substituteInPlace $out/libexec/utsushi/get-text-orientation \
      --replace '$convert' ${imagemagick}/bin/convert
  '';
```
