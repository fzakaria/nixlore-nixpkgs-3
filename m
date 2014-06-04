From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ffmpeg dependency to 0.10 in oraclejdk7
Date: Wed, 04 Jun 2014 20:03:11 +0000
Message-ID: <2101.c45143872@nixpkgs.nixlore.dev>
In-Reply-To: <2101@nixpkgs.nixlore.dev>
References: <2101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2101#issuecomment-45143872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is that libav and ffmpeg provide essentially the same libraries, e.g. the used `libav_0_8` provides `libavcodec.so.53` and `ffmpeg` provides `libavcodec.so.55`. Neither is the one you're writing about, but that one is provided by `ffmpeg_0_10`.  :-) I think the sonames should be checked; it's likely that 0.10 will cover all libav\* libs and libav is just redundant.

Note that changing the first soname number means breaking the ABI according to ffmpeg docs.
