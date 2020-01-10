From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: init at 99 (and updates)
Date: Fri, 10 Jan 2020 01:39:36 +0000
Message-ID: <72306.r340915299@nixpkgs.nixlore.dev>
In-Reply-To: <72306@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306#pullrequestreview-340915299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this package has above-average quality and can be merged. I have built it using sandboxing on NixOS x86_64 and tested the basic functionality.

- One small wish/suggestion would be to package the server as a seperate derivation, to prevent pulling in pulseaudio on a headless machine, but I can also propose the change after it was merged.

- Also I noticed it does not seem to like SDL_VIDEODRIVER=wayland, which I have set in my environment, but this is a problem for upstream. It might be good to add set SDL_VIDEODRIVER to x11 explicitly in the wrapper for users who have set it to wayland in their environment (because most applications just work with it).

  ```
  [I] Initialized Discord rich presence.
  arc.backend.sdl.SDLError: wayland not available
  	at arc.backend.sdl.SdlApplication.check(SdlApplication.java:181)
  	at arc.backend.sdl.SdlApplication.init(SdlApplication.java:80)
  	at arc.backend.sdl.SdlApplication.<init>(SdlApplication.java:30)
  	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:46)
  [I] Sending crash report.
  [I] Crash sent successfully.
  ```
  This is not critical though because every person who has set this variable manually in their setup will know what to do from the error message.

- You may want to squash all of those commits together.

Reviewed-by: ghost <ghost@users.noreply.github.com>
