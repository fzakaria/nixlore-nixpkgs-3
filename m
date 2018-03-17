From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson sometimes generates incorrect GIR paths
Date: Sat, 17 Mar 2018 23:31:12 +0000
Message-ID: <34988.c373960559@nixpkgs.nixlore.dev>
In-Reply-To: <34988@nixpkgs.nixlore.dev>
References: <34988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34988#issuecomment-373960559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the patch is the problem. The supplied regex matched too eagerly:

```
      libfwupd.so.2 => /build/fwupd-1.0.5/build/libfwupd/libfwupd.so.2 (0x00007ffff7bbd000)
                                                ^^^^^^^^^^^^^^^^^^^^^^
      libgweather-3.so.15 => /build/libgweather-3.28.0/build/libgweather/libgweather-3.so.15 (0x00007ffff7bae000)
                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

```

Simple change should fix it.
