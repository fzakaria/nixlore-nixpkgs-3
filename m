From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find Firefox in GNOME on Fedora
Date: Thu, 27 Oct 2016 22:17:38 +0000
Message-ID: <19934.c256785937@nixpkgs.nixlore.dev>
In-Reply-To: <19934@nixpkgs.nixlore.dev>
References: <19934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19934#issuecomment-256785937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They most likely rely on it [defaulting](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html) to `/usr/local/share/:/usr/share/` if not defined; extending this default instead of overwriting will probably fix the problem, though this mixing probably also isn't completely without dangers.
