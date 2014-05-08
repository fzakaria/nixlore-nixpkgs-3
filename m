From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: default.upstream ?
Date: Thu, 08 May 2014 01:00:46 +0000
Message-ID: <2545.c42503049@nixpkgs.nixlore.dev>
In-Reply-To: <2545@nixpkgs.nixlore.dev>
References: <2545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2545#issuecomment-42503049
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are lots (38) of files named `default.upstream` like [this](/NixOS/nixpkgs/pkgs/development/tools/slimerjs/default.upstream.git) or [that](/NixOS/nixpkgs/pkgs/os-specific/linux/sysdig/default.upstream) that seems to be a nice attempt to automatically generate attributes, but there's no way to evaluate these files within nixpkgs.
> 
> I guess this is the work of solely @7c6f434c. Could you share the hacks?
> Perhaps these can be rewritten to use purely nix solutions like using `--read-write-mode` or recursive nix.

It is in the build-support/, the script is called update-walker.

Unlike monitor, these work even for initial package addition (I add
package with unspecified src, and update it immediately).

Also, it is a command-line tool, and I haven't yet gotten around to
write any command-line wrapper around the monitor.

And some of these upstream descriptions handle updates that cannot be
automatically caught by the monitor yet.
