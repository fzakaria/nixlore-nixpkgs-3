From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Mon, 23 Nov 2026 10:49:52 +0000
Message-ID: <587988.r6020309867@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#pullrequestreview-6020309867
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123104952.dYvU3UTWwm_TVmNWq44BFCWiFG9zvMOQaQk0Jli0dJc@z>

Approved.

Re-tested 6.28899.6 with `nixpkgs-review` on x86_64-linux, i3 on X11:

- Builds fine and the app launches
- Login and chat work
- Tray icon shows up in i3bar and its context menu works (so `libdbusmenu` does the job without `libayatana-appindicator`)

Also checked the upstream amd64 .deb: `libudev.so.1` is a direct `NEEDED` of the main binary, so dropping `systemd` from `runtimeDependencies` is fine since it stays in `buildInputs`, and the added libraries match the dlopen'd sonames (`libdbusmenu-glib`, `libgssapi_krb5`, `libspeechd`, `libpulse`).

Thanks for addressing the feedback!

Reviewed-by: FraioVeio <FraioVeio@users.noreply.github.com>
