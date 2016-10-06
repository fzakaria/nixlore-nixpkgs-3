From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron fails to build on OSX because assertion fails in libcap/default.nix
Date: Thu, 06 Oct 2016 22:00:39 +0000
Message-ID: <19308.c252101117@nixpkgs.nixlore.dev>
In-Reply-To: <19308@nixpkgs.nixlore.dev>
References: <19308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19308#issuecomment-252101117
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I look at the electron expression today, it looks like it has a few things that assume Linux, presumably because it uses a precompiled binary rather than a source release. It might need some work before it works on OSX. The current expression seems to be using `patchelf`, `libXscreensaver`, and the url mentions linux. Might be worth coordinating with @travisbhartwell to figure out how to make it more friendly to other platforms?
