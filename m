From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish prints error on startup
Date: Sun, 05 Nov 2017 22:59:39 +0000
Message-ID: <30645.c342013135@nixpkgs.nixlore.dev>
In-Reply-To: <30645@nixpkgs.nixlore.dev>
References: <30645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30645#issuecomment-342013135
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to differences between the ways that `fish` and POSIX shells work, exposed by the wrapping we do with the `fenv` tool, which allows us to load configurations designed for POSIX shells (like `bash`, for example) into a `fish` environment, despite the syntactical incompatibilities between the languages. In this case, the error message is reporting a totally harmless issue: `_` is used to represent the name of the running process in a shell, and `fish` does not allow this variable to be manipulated manually. Because it gets changed in the `bash` environment in the course of the `fenv` call, `fenv` tries to change it in `fish` as well. Because `fish` does not allow this, it prints a warning.

There are some other messages [we've suppressed](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/fish-foreign-env/hide-path-warnings.patch), and we could take a similar approach here. I was thinking that maybe we can just have `fenv`check for the variable with that name and skip exporting it. What do you think, @rnhmjoj @cbarrett ?
