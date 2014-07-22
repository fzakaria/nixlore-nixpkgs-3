From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gstreamer: update to 1.4.0
Date: Tue, 22 Jul 2014 10:40:03 +0000
Message-ID: <3342.c49722987@nixpkgs.nixlore.dev>
In-Reply-To: <3342@nixpkgs.nixlore.dev>
References: <3342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3342#issuecomment-49722987
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see:

>  • The eglglessink element was removed and replaced by the glimagesink element.
>  • The mfcdec element was removed and replaced by v4l2videodec.

Related problems IMHO won't be detectable at build-time, but I have no clue about the possible impact.

The Java change seems only to affect Android:

> On Android the namespace of the automatically generated Java class for initialization of GStreamer has changed from com.gstreamer to org.freedesktop.gstreamer to prevent namespace pollution.
