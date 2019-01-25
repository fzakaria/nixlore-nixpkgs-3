From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.3.0 -> 5.3.2
Date: Fri, 25 Jan 2019 15:34:41 +0000
Message-ID: <54226.c457611937@nixpkgs.nixlore.dev>
In-Reply-To: <54226@nixpkgs.nixlore.dev>
References: <54226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54226#issuecomment-457611937
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting here, it doesn't start since a gdk_pixbuf (iirc, bisected) update broke dbeaver, but the previous version *anyway* didn't work due to that upgrade. I still need to figure out what to do.

```
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fbc49cc37fe, pid=21900, tid=0x00007fbc764b0700
#
# JRE version: OpenJDK Runtime Environment (8.0_192) (build 1.8.0_192-26)
# Java VM: OpenJDK 64-Bit Server VM (25.192-b26 mixed mode linux-amd64 compressed oops)
# Problematic frame:
# C  [libpixbufloader-bmp.so+0x27fe]  gdk_pixbuf__bmp_image_load_increment+0xeee
#
```

Bisected to b9d77e9f518cb2986c093ee53250ec284d855c8a and no, I don't think the gdk_pixbuf update is bad, but there's still something that needs to be fixed, somehow.
