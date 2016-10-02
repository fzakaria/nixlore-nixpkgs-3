From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sun, 02 Oct 2016 18:45:46 +0000
Message-ID: <19167.c250987675@nixpkgs.nixlore.dev>
In-Reply-To: <19167@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#issuecomment-250987675
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On October 2, 2016 9:13:00 PM GMT+03:00, Joel Moberg notifications@github.com wrote:

> I agree that applications should use system settings where possible.
> Btw now that gtk support is enabled am not sure that the infinality
> patch is needed if font rendering is provided by gtk.

Infinality would still be useful in case application wants to have some other style besides GTK or perhaps its own widgets. 

> The infinality patch I believe make java use system defaults for font rendering,

Nice! It shouldn't hurt to set this in wrapper anyway I'd say in case Infinality support is disabled (we have a flag after all). 

> I
> don't know how to check if the DPI match.

As far as I know GTK is the only DPI-aware backend, Infinality doesn't help with that. 

> I don't know what is best but the options you linked too can also be
> set by a wrapper.

## That's precisely my idea. I don't want to add anything extra besides those that set GTK as a default style and enable system font settings. 

Nikolay.
