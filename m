From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Fri, 25 Dec 2015 09:45:54 +0000
Message-ID: <9993.c167216861@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-167216861
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure. Due to inability to make OpenCL work on Nixos (and I tried),
i switched back to Arch linux.
On Fri, Dec 25, 2015 at 04:39 Tony notifications@github.com wrote:

> I want to look at separating libglx.so in both packages into their own
> derivations so that if ati unfree is selected in configuration.nix the
> libglx.so which ships with catalyst becomes the link to libglx.so and the
> collision is avoided. Obviously whilst being mindful that a removal of
> catalyst needs to reverse the link so that the libglx.so shipped with the
> xserver becomes the default libglx.so.
> Are there any examples within nixpkgs I can look at which do a similar
> thing? Does it seem likely that what I want to try to do is even a thing?
> Cheers :)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-167188757.
