From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 09:01:49 +0000
Message-ID: <8494.c115173439@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115173439
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the libmysql output, it makes it easier to deal with nulls in
buildinputs and allows you to differentiate the deivations of mysql /
libmysql in the future, if you end up with something like libpulseaudio.

On Thu, Jun 25, 2015, 02:00 William Kennington william@wkennington.com
wrote:

> Sure we could do this in O(n) time based on inputs by passing in an array
> of directories to check. This is not the same as the nix checks because we
> are ensuring certain reference never happen, even if they don't create
> cycles. All nix seems to check for at the moment is cycles. For example, I
> don't want bin to ever depend on dev which does happen in some packages
> accidentally. However, dev will never depend on bin so it wouldn't be a
> cycle in the accidental case and then not detected. Like I mentioned
> earlier, a lot of this stuff should be part of the stdenv and used as an
> enablable option.
> 
> On Thu, Jun 25, 2015, 01:53 Eelco Dolstra notifications@github.com
> wrote:
> 
> > Maybe this should be done on the multiple-outputs branch?
> > 
> > Also, why libmysql instead of mysql.lib?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115168612.
