From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Wed, 11 Dec 2019 05:27:02 +0000
Message-ID: <75389.c564385919@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-564385919
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij This package shouldn't even be called `slim`. It isn't slim anymore, it's a package you have taken ownership of and continued. It's likely to proliferate in use. You should even rename the slim module to `slim-ng`.

Also, what about:
* systemd services/session
* the bug in the screen locker https://github.com/iwamatsu/slim/issues/4
* issues mentioned by @jtojnar 

I'd also want to **emphasize** the importance of xdg spec compliance.

And the biggest issue is wayland, it can't start wayland sessions.
You don't actually have to rewrite it to run on wayland, at minimum could it start a wayland-session?
We did mention that lightdm doesn't have this capability, but it's only on NixOS.
I've recently contributed https://github.com/canonical/lightdm/commit/03f218981733e50d810767f9d04e42ee156f7feb, and it should soon work properly on nixos.


So I'm seeing this being blocked on some code changes.
I'm not equipped to review C++ code, since you are making changes to slim's code I feel the need for someone with the know-how to review your work and diff the changes from the prior project.

---

I mentioned how if a community member forked and continued the project we'd be in good hands.
I'm glad this has happened.
