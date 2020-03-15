From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opengl: enable S3TC by default
Date: Sun, 15 Mar 2020 04:15:04 +0000
Message-ID: <82630.c599165706@nixpkgs.nixlore.dev>
In-Reply-To: <82630@nixpkgs.nixlore.dev>
References: <82630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82630#issuecomment-599165706
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually curious whether libtxc_dxtn is still needed for anything these days. I can't figure out what or how it would get loaded by anything (it's not a build time dependency, so presumably there is some kind of plugin system that would load it?) and it doesn't seem like the package is carried by the likes of Debian and others anymore.

In any case, I'm in strong favor of removing the option and either 1. getting rid of libtxc_dxtn; 2. just using the s3tc version by default. The current option is technical debt that ~nobody will use and can easily be implemented with local overrides if people really strongly care.
