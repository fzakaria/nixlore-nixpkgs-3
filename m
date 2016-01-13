From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support
Date: Wed, 13 Jan 2016 08:51:36 +0000
Message-ID: <12345.c171218409@nixpkgs.nixlore.dev>
In-Reply-To: <12345@nixpkgs.nixlore.dev>
References: <12345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12345#issuecomment-171218409
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The boot up text you should be able to hide using plymouth (you should use journalctl to read system logs instead.)
kde 4 does not support high dots per inch displays and is abandoned software.
I think kde 5 has ongoing work in this area.
Firefox has support (I think I read about it last year,) as does chromium.

In the short term, you can increase font size in kde control center or install kde 5 and see how you get on with that.
In the long term - will kde 5 become the default to make this a none issue?
Not my decision. But, I will say that sddm (the recommended display manager for kde 5) is a very long way off being ready for prime time imo.
When sddm fails it just makes the screen go all black or all white and if you are lucky you get some messages of varying usefulness in your system log.
sddm does not make enough checks when it initialises in order find out if the resources it wants to use are supported by the hardware. For example sddm does not check what opengl versions are provided by the display driver, what the minimum opengl version the qt library supports and whether or not to error out properly if it cannot run due to the opengl version not being high enough in the driver. It just runs and crashes.
sddm does not check properly that it is running and has not crashed and if so return control of X back to the server and exit. It just sits there if it fails instead.

So imo we will just have to wait and see if the developers responsible for sddm build robustness into their display manager. I just hope they don't focus too much on new features and get their core fault tolerant in the up coming months. I'm sure they will the software is still quite new.
