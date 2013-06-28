From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Fri, 28 Jun 2013 22:22:01 +0000
Message-ID: <687.c20217778@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20217778
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it... well see for yourself: [Image of my computer](https://instance.matejc.scriptores.com/Members/matejc/public/2013-06-28-233045.jpg/image_view_fullscreen)

This happens with kernel => 3.4, with 3.2 works fine...
... or does it? Here is the output of glxinfo:

``` bash
$ glxinfo
name of display: :0.0
X Error of failed request:  BadRequest (invalid request code or no such operation)
  Major opcode of failed request:  155 (GLX)
  Minor opcode of failed request:  19 (X_GLXQueryServerString)
  Serial number of failed request:  16
  Current serial number in output stream:  16
```

dmesg doesn't show anything new when I run glxinfo.
But there are errors in it: https://gist.github.com/anonymous/5888565
To be exact:

```
[   14.902644] [fglrx] ATIF platform detected with notification ID: 0x81
[   14.907826] [fglrx:firegl_get_console_mode_info] *ERROR* Get Console Mode failed
[   15.183446] mtrr: your BIOS has configured an incorrect mask, fixing it.
```

To be exact there is one more issue that I have, now I think it might be related:
I can NOT get to the any of the ttyX, even enabled manual on 8 is unreachable - it is just a blank screen.

Thanks!
