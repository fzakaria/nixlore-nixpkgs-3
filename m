From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for the Polari IRC app
Date: Fri, 12 Dec 2014 14:13:50 +0000
Message-ID: <5264.c66777010@nixpkgs.nixlore.dev>
In-Reply-To: <5264@nixpkgs.nixlore.dev>
References: <5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5264#issuecomment-66777010
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

telepathy-idle should be installed in the user environment, hence polari needs `propagatedUserEnvPkgs`. I've made the change myself. But that wouldn't be enough, because it needs the dbus activation service to be recognized by dbus. The session dbus looks into `/nix/var/nix/profiles/default/share/dbus-1/services`, which is not the user profile.

So:
1) It works if one adds `services.dbus.packages = [ telepathy_idle ];` to nixos conf.
2) Let's say one wants to use it for the user only, and I think it's something that we want anyway somehow. We should add the user profile to the dbus session configuration, so that one can install with `nix-env -i polari` and will work.

Merged manually in f28eff8 thanks, as it works by adding telepathy-idle to nixos conf. That's enough for now.
