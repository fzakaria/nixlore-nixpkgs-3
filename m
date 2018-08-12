From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma/xfce/enlightenment: improve detection of application mime types for apps that use GIO (firefox)
Date: Sun, 12 Aug 2018 21:44:59 +0000
Message-ID: <44866.c412373925@nixpkgs.nixlore.dev>
In-Reply-To: <44866@nixpkgs.nixlore.dev>
References: <44866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44866#issuecomment-412373925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine. In the long run we should probably have freedesktop module that should handle this and be depended on by the DEs.

> Separately, I'd like to talk about whether `system-path.nix` is doing the right thing. It feels quite fragile to just be relying on the presence of these executables, and I don't know what would be lost by always running them (and referring to the packages directly).

I guess the late binding is used to prevent introducing those utilities on servers/more lightweight systems.
