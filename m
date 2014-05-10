From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uzbl doesn't work out of the box
Date: Sat, 10 May 2014 16:28:22 +0000
Message-ID: <2332.c42746605@nixpkgs.nixlore.dev>
In-Reply-To: <2332@nixpkgs.nixlore.dev>
References: <2332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2332#issuecomment-42746605
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What version of nixpkgs are you using? Because that should have been fixed
since months.

On Sat, May 10, 2014 at 1:46 PM, Michael Raskin notifications@github.comwrote:

> > Still no good:
> >
> > ```
> > [shana@lenalee:~/images/4chan/misc]$ uzbl-browser
> > 
> > (.uzbl-core-wrapped:14734): GLib-GIO-ERROR **: No GSettings schemas are
> > installed on the system
> > Trace/breakpoint trap
> > 
> > [shana@lenalee:~/images/4chan/misc]$ uzbl-tabbed
> > 
> > ** (process:14740): WARNING **: Trying to register gtype
> > 'GMountMountFlags' as enum when in fact it is of type 'GFlags'
> > 
> > ** (process:14740): WARNING **: Trying to register gtype
> > 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'
> > 
> > ** (process:14740): WARNING **: Trying to register gtype
> > 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
> > .uzbl-event-manager-wrapped: ERROR: event manager already started with
> > pid 14737
> > 
> > (.uzbl-core-wrapped:14742): GLib-GIO-ERROR **: No GSettings schemas are
> > installed on the system
> > 
> > [shana@lenalee:~/images/4chan/misc]$ uzbl-core
> > 
> > (.uzbl-core-wrapped:14746): GLib-GIO-ERROR **: No GSettings schemas are
> > installed on the system
> > Trace/breakpoint trap
> > 
> > ```
> >
> > The only change I can see is that `uzbl-tabbed` now starts a window
> > rather than throwing a library error but this window keeps being grey and
> > title bar stating `Loading`.
> >
> > Perhaps this should be re-opened.
>
> Ouch, GTK changes now requires us to set XDG_DATA_DIRS everywhere…
>
> PATH="$(nix-build --no-out-link '<nixpkgs>' -A uzbl)/bin/:$PATH"
> XDG_DATA_DIRS=$(nix-build --no-out-link '<nixpkgs>' -A
> gnome3.gsettings_desktop_schemas)/share/gsettings-schemas/gsettings-desktop-schemas-3.10.1/
> uzbl-browser http://ya.ru
>
> should work.
>
> Should we add the wrapping into setup-hooks of GTK? Or do we want to
> avoid such a big rebuild?
>
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2332#issuecomment-42739622
> .

##

www.debian.org - The Universal Operating System
