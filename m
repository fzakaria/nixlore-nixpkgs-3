From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Tue, 10 Jun 2014 10:55:55 +0000
Message-ID: <2692.c45599387@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-45599387
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's unfortunate that such things happen... e.g. when running xfce4session the session is killed on typical nixos-rebuild switch (whenever dbus gets restarted IIRC); or trying to resume into the updated system after suspend-to-disk will also fail (at least when kernel changed).

I don't know how to approach such updates, where you may need some restarting action.
