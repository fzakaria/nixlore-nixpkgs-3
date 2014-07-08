From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Remove bash-ism in setup-hook.sh
Date: Tue, 08 Jul 2014 13:50:28 +0000
Message-ID: <3204.c48338033@nixpkgs.nixlore.dev>
In-Reply-To: <3204@nixpkgs.nixlore.dev>
References: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204#issuecomment-48338033
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requiring `bash` is fine, but we should do a better job of it obvious that we doh. Hard-coding `/bin/sh` at the top of the file is misleading. At the same time, I don't want the script to say `/bin/bash` either, because that path doesn't exist on NixOS. Maybe putting `@shell@` into the shebang is the way to go? I see that variable used later in the script anyway.
