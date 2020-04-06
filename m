From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Mon, 06 Apr 2020 09:51:25 +0000
Message-ID: <84008.c609692966@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-609692966
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 14:54 04.04.20, Florian Klink wrote:
> On 20-04-04 12:42:52, Vincent Ambo wrote:
> >> So if we'd move `notmuch-emacs-mua` to a separate `emacs` output and add some release notes explaining it now needs to be obtained from the `notmuch.emacs` output, this should be fine.
> >
> >If you're splitting it, then the Emacs client itself should also be moved to that output to avoid confusion.
> 
> You mean `$out/share/emacs`, right?
> 
> I don't see any other emacs-related things in `$out`…

Just my 2 cents. Haven't actually opend the GH page for this PR so I
only got what GH decided to send via mail.

I don't know an example from the top of my head but I think for other
plugin systems we have code that basically does `plugin.someEditor or plugin`
to automatically convert a package that is a plugin for `someEditor` (or
`someSoftware`) to a plugin (or the path of the plugin).

Don't we have a similar system for emacs? If not, wouldn't that make
sense? I sounds better then having to ask each user update their
configuraiton just because some binary build also supports a plugin for
some editor. Also it should keep the domain knowledge (of where the
plugin code in the notmuch package is) to the notmuch package.
