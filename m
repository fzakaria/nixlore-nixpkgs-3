From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Sun, 30 Jun 2013 16:26:07 +0000
Message-ID: <687.c20249865@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20249865
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been  playing around with offline's code...

```
  # Fix dri and link fglrx_dri.so
  system.activationScripts.drifix = ''
      # Create the required /usr/lib/dri/fglrx_dri.so;
      mkdir -p /usr/lib/dri
      ln -fs /run/opengl-driver/lib/dri/fglrx_dri.so /usr/lib/dri/fglrx_dri.so
  '';
```

This changes everything (tested only on kernel 3.2)!
Trying other kernels.. will report...

Thanks!
