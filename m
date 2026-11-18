From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Wed, 18 Nov 2026 07:45:09 +0000
Message-ID: <587988.r5952539243@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#pullrequestreview-5952539243
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118074509.74zgX_2Azrof5lC87dlckc5Cl5DnGWKc0JGpvXEPaxo@z>

@brudel I was able to verify basic functionality end-to-end.

The `wayland` entry in `runtimeDependencies` looks redundant. It isn't listed as a dependency in the .deb, and libgdk-3 already links against libwayland-client/cursor/egl. I removed it and everything still ran fine in my Wayland environment.

On the other hand, the main binary references `libspeechd.so.2` and `libgssapi_krb5.so.2`, but neither is in the RUNPATH. Adding `speechd-minimal` and `krb5` to `runtimeDependencies` makes both resolve and only grows the closure by about 0.5 MiB. nixpkgs' electron-bin includes both as well.

Cowork tasks also worked fine with `withCowork = false`. The app logs only show `workspace VM not supported`. When I asked, Claude said it was running in a cloud session. By default, cloud sessions seem to take priority even with `withCowork = true`. I looked for a setting to prefer a local environment but couldn't find one. How does it behave with your settings?

IMO defaulting `withCowork` to false would be preferable with what we know now. The closure would be 2.0 GiB rather than 2.7 GiB.
