From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Wed, 08 Jul 2020 08:20:35 +0000
Message-ID: <71554.c655367918@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-655367918
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The superuser popup is supposed to set cap_sys_nice on vrcompositor-launcher, that's all it does.

If you don't allow that, SteamVR works but if you do it manually, the executable apparently takes a different code path and can't find libraries it depends on anymore.  

Perhaps we should get in touch with Valve at this point, I'm pretty sure it's their application doing something weird now; not us.

I'll get a FHS compliant distro and check where SteamVR expects to find the libraries with the cap, maybe that can give us a hint.
