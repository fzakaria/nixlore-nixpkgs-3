From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Thu, 17 Oct 2019 11:53:32 +0000
Message-ID: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Creating a Linux-based, DAW that is reliable, reproducible, and doesn't suck to customize

Like with almost everything else too, when setting up Linux for audio work, NixOS could be the ideal solution for the unneccesary decision between control/customization
and reproduceability and could become the go-to OS for these kind of tasks.

Right now though it's counter-intuitive and hacky to setup an hybrid system via NixOS configuration, even more than on many other distros.

### What I'm currently starting to work on:

- [ ] **re-invent a more unified but also more flexible sound configuration** (deprecate at least some of: `hardware.pulseaudio`, `sound.mediaKeys`, `sound.extraConfig`, `services.jack.alsa`, `services.jack.loopback`, `nixpkgs.config.pulseaudio`), rethinking audio backend composing, make sound backends able to depend on - instead of fighting against each other.

- [ ] **replace pkgs.jack2**: Distinct between jack2 and jack2dbus, (`pkgs.jack2` should be normal `jackd` and not `jackdbus`, which should be called `pkgs.jack2dbus`, 
and the confusing plain alias `pkgs.jack2Full` should be deprecated or re-assigned.

- [ ] **jack2: 1.9.12 -> 1.9.13** [releases](https://github.com/jackaudio/jack2/releases) [first release after two years, upstream 11d ago] 

- [ ] `init/upgrade/repackage/integrate`: **zita-\*** jack tools

- [ ] integrate and obsolete https://github.com/musnix/musnix

- [ ] improve **nixpkgs.config.jack**, **nixpkgs.config.pulseaudio**, etc.

- [ ] **sort/sub-categorize & upgrade** some audio pkgs in nixpkgs

- [ ] first-class support for [TidalCycles](https://github.com/tidalcycles/Tidal), [Vivid] 
       (https://hackage.haskell.org/package/vivid), [SuperDirt] 
       (https://github.com/musikinformatik/SuperDirt)
       and friends/dependencies, tested in [neo]vim & Atom,
       (won't start bothering with emacs for this)

### What I need advice for:

- [ ] optimally **package real-time kernel** (+ nvidia-unfree support `?`)

- [ ] optimally **solve** https://github.com/NixOS/nixpkgs/issues/6860

- [ ] HTML 5 web browser with **Jack support**

- [ ] anything regarding Mac OSX

- [ ] persuade the author of this great piece of software to set it open-source: 
https://cancel.fm/ripcord/ (Discord alternative client, based on Qt and ALSA) [Author's Official Discord Server](https://discord.gg/XWbKGGv) xD

**More to come...**

*random / related / cinda kool:*
https://tidalcycles.org/index.php/Welcome
https://github.com/tidalcycles/Tidal/wiki/Notes
https://veda.gl/
https://butterchurnviz.com/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71283
