From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Tue, 28 May 2019 20:24:33 +0000
Message-ID: <62169.c496675266@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-496675266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Thanks for opening the issue to discuss. Here's my understanding (echoing some points above):

1. Directly linking to host libraries is risky. #9415 mentions a libwayland conflict. And I think using system libs requires patchelf to fixup the rpaths. Do correct me if I'm wrong.

2. For direct rendering, there are several existing solutions for installing the correct drivers in the nix store. nvidia-x11 looks nice but seems like it's only for nvidia + linux? [nixGL](https://github.com/guibou/nixGL) works for a wider range of configurations, but it requires the user to know their vendor and version number. To make this "just work" we'd probably need to write some scripts to detect the user's config and setup continuous integration for as many configurations as possible (os x graphics card), and add new test cases as people report that things don't work. For example, an edge case of nouveau mixed with nvidia was problematic for me when using nixGL for the first time.

3. Software rendering indeed is limited. But as a baseline / fallback option I think it's very important. In many cases it's actually fine to just use software rendering (e.g. code editors, simple qt apps, kcachegrind). __GLX_VENDOR_LIBRARY_NAME=mesa sounds like the best thing to use, but I need to thoroughly test it first.

4. Local indirect rendering is sort of a hack, but can be considered a last resort if the user can't get direct rendering to work. You'd symlink libGLX_indirect.so to a generic lib like libGLX_mesa.so (__GLX_VENDOR_LIBRARY_NAME=mesa might also work, need to test) and set LIBGL_ALWAYS_INDIRECT=1 in your environment. Requires an X server with the "+iglx" flag. It allows you to link your app to generic libs and send GLX requests over a local pipe or shared memory to your X server which is linked to your system libGL.so. It's one level of indirection for a clean nix / system boundary.

Am I missing a viable alternative?
