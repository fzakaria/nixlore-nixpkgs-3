From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch: "failed to initialize update status ui, or create initial window"
Date: Mon, 26 Jun 2017 06:29:02 +0000
Message-ID: <21532.c310974064@nixpkgs.nixlore.dev>
In-Reply-To: <21532@nixpkgs.nixlore.dev>
References: <21532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21532#issuecomment-310974064
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better than `xhost +` would be if the `XAUTHORITY` environment variable were preserved inside the FHS environment. I've verified that if before running a game I manually set that variable to the value it has in my regular shell, then the game works even without `xhost +`. One way to confirm that for yourself is to prefix the invocation of the game you're trying to play like so:

```
steam-run env XAUTHORITY="$XAUTHORITY"
```

Since the effect of `xhost +` is to completely disable security for connections to the X server, that should not be a recommended approach.

Is this just a matter of adding `XAUTHORITY` to `envvars` in `chroot-user.rb`, since `DISPLAY` is already there?
