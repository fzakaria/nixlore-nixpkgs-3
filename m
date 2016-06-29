From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amarok not working with phonon + gstreamer + pulseaudio + kde5
Date: Wed, 29 Jun 2016 01:45:02 +0000
Message-ID: <16588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16588
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't seem to make Amarok play any music.  The initial symptom was that `PHONON_BACKEND_DEBUG=3 PHONON_SUBSYSTEM_DEBUG=1 amarok --debug` printed:

```
"Warning: You do not seem to have the base GStreamer plugins installed.
All audio and video support has been disabled"
Phonon::GStreamer::Backend: Failed to initialize GStreamer
```

... the play controls looked to be drawn incompletely (only a play button, no skip fwd/back, etc.), and the phonon settings dialog was completely empty.

After some digging, I hit upon the distinction between `GST_PLUGIN_SYSTEM_PATH` and `GST_PLUGIN_SYSTEM_PATH_1_0`.  Only the latter was set in my environment, because I'm using kde5 and its nix expression (at `nixos/modules/services/x11/desktop-managers/kde5.nix`) only sets that.  However, amarok looked to be wanting the former since it depends on gstreamer-0.10:

```
$ nix-store -q --graph $(dirname $(dirname $(readlink -e $(type -p amarok)))) | grep 'gst.*->'
"/nix/store/vf7n11vh8sksa70gp3l2bsvv3h3j0f3p-gst-plugins-base-0.10.36" -> "/nix/store/i8r91xw4b5bg0349kdc7hr4pc63cnxqf-qt-4.8.7" [color = "red"];
"/nix/store/vj9jznlp4y6s2c3c8vnc7him20i6iiim-gstreamer-0.10.36" -> "/nix/store/i8r91xw4b5bg0349kdc7hr4pc63cnxqf-qt-4.8.7" [color = "green"];
"/nix/store/vj9jznlp4y6s2c3c8vnc7him20i6iiim-gstreamer-0.10.36" -> "/nix/store/vf7n11vh8sksa70gp3l2bsvv3h3j0f3p-gst-plugins-base-0.10.36" [color = "burlywood"];
```

So I added this to `configuration.nix` (cribbed from `kde4.nix`):

```
environment.profileRelativeEnvVars = {
  GST_PLUGIN_SYSTEM_PATH = [ "/lib/gstreamer-0.10" ];
};
```

and added `gst_all.gstPluginsBase` to `environment.systemPackages`.  This instead yielded a crash in `Phonon::Gstreamer::MediaNode::linkMediaNodeList`.  Adding `gst_all.gstPluginsGood gst_all.gstPluginsBad gst_all.gstPluginsUgly` didn't help.  Flailing some more, I added `gstreamer`; that turned the crash into a hang: the amarok window appears but does not draw completely.

At this point I _think_ that the problem is that `pkgs/development/libraries/phonon/backends/gstreamer.nix` depends on gstreamer 1.x, while amarok depends on gstreamer 0.x.  I tried tweaking the former to use `gst_all` instead of `gst_all_1`, but that produced a build failure:

```
-- Checking for module 'gstreamer-1.0'
--   Package 'gstreamer-1.0' not found
```

It doesn't look easily possible to build amarok against `gst_all_1`, since its dependency comes indirectly via `qt`.

I'm hoping for some help from @ttuegel, whose name is all over the relevant git logs.  :)
## Technical details
- System: `16.09.git.53c0a7d (Flounder)` (based on `nixos-unstable` @ 453086a)
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09.git.5431facM`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16588
