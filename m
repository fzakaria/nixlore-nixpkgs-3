From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 02:46:48 +0000
Message-ID: <7013.c86794773@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86794773
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel 

After fixing the SDL problem, we run into the following while building ffmpeg:

```
error: Package ‘frei0r-plugins-1.4’ in ‘/Users/swhitt/nixpkgs/pkgs/development/libraries/frei0r/default.nix:16’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```

Obviously I could just fix frei0r-plugins on Darwin, but I believe there are a few more interesting observations to make first:

1) If I'm understanding your description of null switching correctly, ffmpeg should simply build with frei0r-plugins turned off. However, this does not happen; instead we see the above evaluation error. It is clear that other dependencies will behave the same way. How should we proceed?
2) I don't believe ffmpeg was dependent on frei0r-plugins prior to the refactor (ie, this dep was disabled by default).
3) frei0r-plugins depends on opencv. Opencv can optionally be compiled with a dependency on ffmpeg (this is extremely common and useful to do). This would yield a circular dependency.

One more question. Consider the following argument to generic.nix:

```
 , libtheora ? null # Theora encoder
```

Callpackage sees the libtheora attribute, so it passes libtheora in. This overrides the null default value. In what situation is the null default value ever used? In other words, how is this ever different from writing this:

```
, libtheora # Theora encoder
```

Thanks!
