From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 17:23:30 +0000
Message-ID: <2021.c40626889@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40626889
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kirill Elagin notifications@github.com writes:

> @bluescreen303 How do they work now? No need to build every package
> flavour with every library flavour. Every package flavour has exactly
> one dependency on the library (that is, in the worst case each package
> flavour will pull one flavour of a library, and this flavour of a
> library will, probably, pull some other library but again just one
> flavour).

If I enable some feature (like apng support in libpng) I want other
packages to use it. Just having hydra build a apng-flavour is not useful
if nothing uses it. Another example is certain codecs support in the
ffmpeg library. Enabling all patent-encumbered codecs (flavour="non-US")
is of no use if all videoplayers still use the default ffmpeg flavour.

Currently, I use the packageOverrides mechanism to tell the rest of
nixpkgs that libpng = libpng.override { apngSupport = true; }.
However, because of this, I need to build almost every GUI package from
source. There are many more settings/plugins like this available in
nixpkgs, but because of the rebuilding-behaviour they trigger, they
aren't used very frequently.

> If you are using a custom flavour of the package, you build it
> yourself; if it pulls a custom flavour of a library, you build it
> yourself.
> 
> That's exactly what's happening right now.

By adding a the more easily accessible "flavours" idea, people will want
to use these features more and get bitten by massive rebuilds too.
As there probably isn't a nice and easy solution to this problem, I
don't think making these features more easily accessible does any good.

You mentioned having hydra automatically build all flavours of packages,
but as I pointed out, in case of libraries, this doesn't make any sense
without also building depending packages against these flavours.

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40623827
