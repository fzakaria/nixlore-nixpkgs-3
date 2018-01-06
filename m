From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teensyduino: "processing/app/Base.class" wrong size, unsupported Arduino version. Does not match Arduino 1.8.2
Date: Sat, 06 Jan 2018 03:57:12 +0000
Message-ID: <33147.c355721065@nixpkgs.nixlore.dev>
In-Reply-To: <33147@nixpkgs.nixlore.dev>
References: <33147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33147#issuecomment-355721065
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running on a memory-restricted machine right now so I can't double check the commands -- I may have forgotten a `sudo` when writing up the instructions.

I think the `openjdk` version is definitely the spot. Adding a package specialization pinned to `8u144` seems like an acceptable workaround, but this problem might come back the next time the `arduino` package gets updated. Is there any way to check what OpenJDK update the official arduino is built with? If we can find that out we can add some logic with `arduino` to always build with matching version of OpenJDK.
