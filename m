From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get in contact with Valve (Steam developers)
Date: Tue, 15 Nov 2022 15:11:23 +0000
Message-ID: <63837.c1315450487@nixpkgs.nixlore.dev>
In-Reply-To: <63837@nixpkgs.nixlore.dev>
References: <63837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63837#issuecomment-1315450487
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about native games though? I've had at least one instance where the game crashed on NixOS but worked with the Steam runtime enabled (Talos principle VR).

Steam runtime, or Steam runtime? There are two ways a typical native Linux game (compiled for the `scout` environment) can run:

* [scout LD_LIBRARY_PATH runtime](https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/ld-library-path-runtime.md) (`$STEAM_RUNTIME`)
* [scout-on-soldier container runtime](https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/container-runtime.md#steam-linux-runtime-scout-on-soldier) ("Steam Linux Runtime")

We need better/clearer names for these - the naming conventions have evolved over time and don't necessarily make as much sense as they ideally would.

If you don't force the use of "Steam Linux Runtime", the majority of native Linux games run in the traditional `LD_LIBRARY_PATH` runtime.

If you use Properties -> Compatibility -> Force the use of -> Steam Linux Runtime, then that's a per-game opt-in to the container runtime.

Both runtimes rely on `ldconfig` and `ld.so.cache`, but especially the `LD_LIBRARY_PATH` one.

We are starting to see a few games that either default to the scout-on-soldier container runtime (Dota 2) or require the sniper container runtime, which is newer than scout (Retroarch and a non-default branch of Wesnoth). Older/unmaintained games will continue to be scout binaries which run in one of the two ways I linked above, so we have to at least semi-support that setup essentially forever. I hope that in future, we'll get to a situation where all new games and most actively-updated games are set up to run in a sniper or newer container (like Retroarch does), but we are not there yet.

It is possible that we might eventually switch all surviving scout binaries to run in the scout-on-soldier container runtime instead of the `LD_LIBRARY_PATH` runtime, but I don't think we will want to do that until/unless the wider ecosystem forces us into it - we don't want to make old games regress, so we would probably only consider that change if it looks like it will fix more games than it breaks.

> Is there a way to make Steam run everything via its runtime by default (without modifying user state)?

For most native Linux games built for the scout environment, Steam defaults to the scout LD_LIBRARY_PATH runtime (as modified by `$STEAM_RUNTIME` if you set it, but that's unsupported), and can be switched to the scout-on-soldier container runtime via Properties -> Compatibility. I don't think there is currently a way to make it switch to preferring the scout-on-soldier container runtime for all games globally. If you think there should be, a feature request in https://github.com/ValveSoftware/steam-for-linux/issues would be the way to show Valve that distros and userswant that.

I *think* the Steam Deck might already make more use of the scout-on-soldier container runtime than ordinary desktop Linux does, so Steam might already have some code for this internally (but I don't have a Steam Deck or access to the internals of Steam, so I have no more insight here than you do).

For Dota 2 and maybe more games in future, the scout-on-soldier container runtime is the default (but it's possible to swap back to the scout LD_LIBRARY_PATH runtime).

For games that require sniper or another newer container runtime, like Retroarch and likely more games in future, the only option is to use that container runtime.

For Windows games running under Proton / Steam Play, the Proton version in use determines the runtime environment. Current versions of Proton (5.13 to 7.0) use the soldier container runtime, which is mechanically the same as sniper, but older. Future versions of Proton are likely to switch from soldier to sniper, to get sniper's newer libraries (I don't know a timeline for this, maybe 8.0 will make that switch, maybe not). Old versions of Proton (5.0 or older) use the scout LD_LIBRARY_PATH runtime.

> It's not clear to me however whether or not we want Steam to use our newer libraries over the runtime's in all cases. We move fast (a rolling channel similar to Fedora Rawhide and a stable one similar to regular Fedora releases) and wouldn't want to break peoples' gaming setups.

For the graphics driver stack and the core libraries that they depend on (glibc, libdrm, that sort of thing), there is really no option: we have to use modern libraries, otherwise modern GPUs can't work correctly. The Steam Deck uses SteamOS 3 (derived from Arch Linux) which is a rolling release, and my personal system has Debian testing/unstable which is another rolling release, so you're not alone here!

For application-level libraries (outside the graphics driver stack) like SDL, PulseAudio and libjpeg, the handling is different depending on whether you're talking about the container runtime or the LD_LIBRARY_PATH runtime.

The container runtime avoids using libraries from the host system if it doesn't strictly need to. This is one of the reasons why the container runtime exists, in fact. If you want to minimize your dependency on host-system libraries, preferring to use the container runtime is a good way to do that.

The LD_LIBRARY_PATH runtime does not have a good way to do that: it's much simpler than the container runtime, which is why it still works in some scenarios where the container runtime doesn't, but the price it pays for that simplicity is that many of the things the container runtime does are just not feasible to implement. However, in NixOS specifically, because you're using a FHS-like bubblewrap container to run Steam in, you can have some limited control over the libraries that Steam sees by upgrading the FHS container's libraries less aggressively than the libraries used for ordinary NixOS binaries. For instance, you might choose to hold back libraries to be the same version that appears in the latest released Steam Runtime branch, or the same version that appears in the Debian release that the latest Steam Runtime branch is based on. As a hint, that's currently Steam Runtime 3 'sniper', based on Debian 11, while Steam Runtime 4 'medic' is likely to be based on Debian 12 (or maybe 13).
