From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Date: Mon, 20 Jun 2016 03:57:00 +0000
Message-ID: <16327.c227045804@nixpkgs.nixlore.dev>
In-Reply-To: <16327@nixpkgs.nixlore.dev>
References: <16327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16327#issuecomment-227045804
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with gnome 3.18:

``` shellCommands
$ journalctl -b  | grep a11
juin 18 10:58:19 luz3 org.a11y.Bus[950]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
juin 18 10:58:19 luz3 org.a11y.Bus[950]: Activating service name='org.a11y.atspi.Registry'
juin 18 10:58:19 luz3 org.a11y.Bus[950]: ** (process:953): WARNING **: Failed to register client: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.SessionManager was not provided by any .service files
juin 18 10:58:19 luz3 org.a11y.Bus[950]: Successfully activated service 'org.a11y.atspi.Registry'
juin 18 10:58:19 luz3 org.a11y.atspi.Registry[957]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
juin 18 10:59:02 luz3 org.a11y.Bus[1201]: Activating service name='org.a11y.atspi.Registry'
juin 18 10:59:02 luz3 org.a11y.Bus[1201]: ** (process:1239): WARNING **: Failed to register client: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.SessionManager was not provided by any .service files
juin 18 10:59:02 luz3 org.a11y.Bus[1201]: Successfully activated service 'org.a11y.atspi.Registry'
juin 18 10:59:02 luz3 org.a11y.atspi.Registry[1244]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry

```
