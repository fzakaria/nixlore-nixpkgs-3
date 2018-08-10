From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Fri, 10 Aug 2018 16:34:12 +0000
Message-ID: <42053.c412136841@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-412136841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe GDM filters the `NIXOS_GSETTINGS_OVERRIDE` variable, try updating the patch that also adds `GDM_SESSIONS_DIR` variable. Or maybe the overrides are broken – we had some issues on Elementary desktop that I was not able to debug. We should probably work on the dconf module.
