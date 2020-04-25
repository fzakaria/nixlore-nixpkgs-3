From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 23:07:39 +0000
Message-ID: <85744.rc415163906@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc415126721@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc415126721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415163906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modernized DOS emulator";
> +    homepage = "https://github.com/dreamer/dosbox-staging";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ joshuafern ];
> +    platforms = platforms.unix;

### Current

Let's first go over the current behavior, it works like this: If a user installs both dosbox and dosbox-staging declaratively they'll get a warning like this:
```
collision between `/nix/store/d8v98l381qrqy5ls9xkccpx47w1n1y2k-dosbox-0.74-3/bin/dosbox' and `/nix/store/6zma6j90lwfc84fs3130z6b0l7dyk2yc-dosbox-staging-v0.75.0-rc1/bin/dosbox'
```
Then they can fix their configuration to pick one or the other. This doesn't mean it's impossible to run both at the same time, you could simply run `nix-shell -p dosbox`to open a shell with vanilla dosbox, or any package, at any time.

Also note that this is pretty common in nixpkgs. There's a ridiculous amount of software packaged and files are bound to collide. Of course that doesn't mean we should settle with the status quo!

### Priority

On the priority suggestion, let's look at the documentation about how it works exactly.
From `nix-env --help`:
> priority can be changed to resolve filename clashes. The user environment build script uses the meta.priority attribute of derivations to resolve filename collisions between packages. Lower priority values denote a higher priority. For instance, the GCC wrapper package and the Binutils package in Nixpkgs both have a file bin/ld, so previously if you tried to install both you would get a collision. Now, on the other hand, the GCC wrapper declares a higher priority than Binutils, so the former’s bin/ld is symlinked in the user environment.

Thinking ahead a bit, what happens when we package other forks, like dosbox-x?
If dosbox-x and dosbox-staging both have symlinks to /bin/dosbox and both are priority 10 which will take precedence? Do we have to make a judgement call here and say that one project is more important by changing the priority to be higher?
