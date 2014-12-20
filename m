From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE and PulseAudio Not Working
Date: Sat, 20 Dec 2014 03:31:09 +0000
Message-ID: <5180.c67723330@nixpkgs.nixlore.dev>
In-Reply-To: <5180@nixpkgs.nixlore.dev>
References: <5180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5180#issuecomment-67723330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the `phonon-4.8.0` use gstreamer-1.0 now,
Instead of revert, could you try `phononBackends` (kde4.nix) with:

```
phononBackends = {
  gstreamer = [
    pkgs.phonon_backend_gstreamer
    pkgs.gst_all_1.gst-plugins-base
    pkgs.gst_all_1.gst-plugins-good
    pkgs.gst_all_1.gst-plugins-ugly
    pkgs.gst_all_1.gst-plugins-bad
...
```

And set `GST_PLUGIN_SYSTEM_PATH_1_0` to `lib/gstreamer-1.0` in `environment.profileRelativeEnvVars`?
