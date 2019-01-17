From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 12:32:53 +0000
Message-ID: <54083.c455156084@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#issuecomment-455156084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, schemas are almost never optional dependency. We can almost always either wrap the program, or replace `g_settings_new` with the trio mentioned above. I can only recall two instances of data files being dependent on GSettings schemas:

- the GNOME Control Center keybindings XML brought up it this PR
- `AutostartCondition=` desktop files (e.g. `${orca}/etc/xdg/autostart/orca-autostart.desktop`), interpreted by [gnome-session](https://gitlab.gnome.org/GNOME/gnome-session/blob/462e44d05585024a66c4db16f46318a7c0c1bfff/gnome-session/gsm-autostart-app.c#L292-356)

I already have somewhat messy patch for the first one and the second one should not be that big of a problem either.

`dconf-editor` and `gsettings` utility are exceptions, where all schemas are optional. But for these, this patch would not help for schemas installed by libraries, unless explicitly added to `systemPackages`. Actually, the only advantage this has on `sessionPath` is that it does not require another option in `configuration.nix`. I think the correct approach here is some kind of introspection of profiles’ transitive dependencies in a wrapper; conflict resolution would be the hardest part.
