From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: determine whether libGL.so.1 is present
Date: Mon, 30 Jan 2017 17:09:41 +0000
Message-ID: <19518.c276122839@nixpkgs.nixlore.dev>
In-Reply-To: <19518@nixpkgs.nixlore.dev>
References: <19518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19518#issuecomment-276122839
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RonnyPfannschmidt You'd need an application that you can run to test if 32-bit OpenGL works. I think you can use `pkgsi686Linux.glxinfo`.

With that you can write a wrapper script around `steam` that:
1) Runs `glxinfo 2>/dev/null` and checks its exit code;
2) Prints a good error message and exits if `glxinfo` failed;
3) `exec`s Steam.

Place this to `runScript` in Steam's `chrootenv.nix` (use `writeScript`).
