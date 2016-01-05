From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Tue, 05 Jan 2016 22:52:58 +0000
Message-ID: <11740.c169160175@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169160175
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When glxinfo is built it cannot see ati-drivers and does not know that ati-drivers are installed

If `glxinfo` relies on drivers to work, I do think it should know about the drivers that are installed when it is built, at least if I understand the problem correctly. If this isn't the case, `glxinfo` ceases to have a purpose.

> use ldd to check paths and run strace on programs

Seems like an overwhelmingly large task.

> Which app is not working?

HipChat, that I know of so far...

> Maybe this is a systemic problem. It wouldn't be a reason to be concerned.

So far NixOS has been the most painful distro I have used in terms of configuration. I am still new to it, and I haven't given up because I have the ability to contribute, and I think the core idea is good. However, if I can't convince myself that installing an application will guarantee that the application will work, including using the correct graphic driver, I will probably move to another distro.

> I don't understand. Graphical applications talk to the xserver, usually using a toolkit library and the xserver handles the driver.

If you don't understand, imagine how I must feel. You are saying only the xserver needs to know about the driver? Why does the xserver not handle things for glxinfo, if you are correct? Why is that an exception? How many exceptions are there?
