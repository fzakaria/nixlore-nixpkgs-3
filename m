From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uzbl doesn't work out of the box
Date: Sat, 10 May 2014 08:38:53 +0000
Message-ID: <2332.c42736289@nixpkgs.nixlore.dev>
In-Reply-To: <2332@nixpkgs.nixlore.dev>
References: <2332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2332#issuecomment-42736289
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no good:

```
[shana@lenalee:~/images/4chan/misc]$ uzbl-browser 

(.uzbl-core-wrapped:14734): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap

[shana@lenalee:~/images/4chan/misc]$ uzbl-tabbed 

** (process:14740): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

** (process:14740): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

** (process:14740): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
.uzbl-event-manager-wrapped: ERROR: event manager already started with pid 14737

(.uzbl-core-wrapped:14742): GLib-GIO-ERROR **: No GSettings schemas are installed on the system

[shana@lenalee:~/images/4chan/misc]$ uzbl-core 

(.uzbl-core-wrapped:14746): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap

```

The only change I can see is that `uzbl-tabbed` now starts a window rather than throwing a library error but this window keeps being grey and title bar stating `Loading`.

Perhaps this should be re-opened.
