From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: Pitivi
Date: Tue, 14 Feb 2017 16:02:04 +0000
Message-ID: <20449.c279749756@nixpkgs.nixlore.dev>
In-Reply-To: <20449@nixpkgs.nixlore.dev>
References: <20449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20449#issuecomment-279749756
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke for me on stable with a different cause:

```
[maarten@maarten-laptop:~]$ nix-shell --pure -p pitivi --command pitivi
Couldn't set locale. /nix/store/1dpfyblhgrad7knv0n6k9n8ajmdll0lh-pitivi-0.96/share/locale unsupported locale setting

(.pitivi-wrapped:19980): Gtk-WARNING **: Locale not supported by C library.
	Using the fallback 'C' locale.
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
ERROR - The following hard dependencies are unmet:
==================================================
- gstgtk not found on the system
Missing soft dependency:
- pycanberra not found on the system
    -> enables sound notifications when rendering is complete
```
