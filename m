From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 14:18:40 +0000
Message-ID: <21345.c268808415@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268808415
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry but I'm not sure what do you mean by targets -- maybe outputs?

`kdeWrapper` doesn't wrap every executable in the `bin` output, but only specific ones. Some packages have utilities programs that aren't intended to be user-accessible; it doesn't make sense to wrap these. I don't see how to make `withPackages` aware of application-specific logic like this.

`kdeWrapper` also does application-specific cycle breaking. For example, `dolphin-plugins` provides plugins for the Dolphin file manager. Building the plugins requires headers and libraries provided by the Dolphin build. The unwrapped Dolphin build cannot depend on the plugins, but the Dolphin wrapper needs to include the plugins! We can do this because the Dolphin expression has application-specific wrapper logic. If we defer making the wrapper to `withPackages`, I don't know how to communicate that logic.
