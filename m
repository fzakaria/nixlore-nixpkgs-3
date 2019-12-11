From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 11:16:34 +0000
Message-ID: <53843.c564495192@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564495192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the research. I would even say we are squashing together three different options:

|Option|Description|GDM|LightDM|SDDM|
|----|---|---|---|---|
|`initialSession`|Session selected in session chooser when no history is available|➖ [gdm#535](https://gitlab.gnome.org/GNOME/gdm/issues/535)|➕ `user-session` key|➖ [sddm#326](https://github.com/sddm/sddm/issues/326)|
|`defaultSession`|Session selected in session chooser at the start of every greeter session (disables session history)|➖ [gdm#542](https://gitlab.gnome.org/GNOME/gdm/issues/542)
🤷‍♀️ `set-session.py`|➖|➖|
|`autologin.session`|Session used for autologin|🤷‍♀️ `set-session.py`|➕ `autologin-session` key|➕ `Autologin>Session` key|

* `defaultSession` is useful even without auto-login if you want to disable session history – for example you use single DE majority of the time but occasionally you need to use a different one.
* `initialSession` is useless most of the time for DMs with session history, if user switches session!
* The problem with previous implementation was that GDM used `defaultSession` and `defaultSession` had a default value, disabling session history on GDM.
* Different users might want different `initialSession` and `defaultSession` values.
