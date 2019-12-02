From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 17.0.352 -> 17.5.327
Date: Mon, 02 Dec 2019 16:32:48 +0000
Message-ID: <67983.c560473238@nixpkgs.nixlore.dev>
In-Reply-To: <67983@nixpkgs.nixlore.dev>
References: <67983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67983#issuecomment-560473238
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlumpMath Looks like you might have gotten further with v18.0 than me, this is what I ran into. I also sent an email to SideFX to see if they had any insight.

After adding some dependencies that the binary appeared to require (nss, nspr, expat, xorg.libXScrnSaver, libxcb, pciutils), I ended up getting this error message:

```
    Qt Error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

    Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, webgl, xcb.

    Qt Error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

    Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, webgl, xcb.

    18323:  (sent by pid 18323)
    Crash log saved to /tmp/houdini_temp/crash.jon_18323_log.txt
```
```
    Crash report from jon; Unknown App Version 18.0.287 [linux-x86_64-gcc6.3]
    Uptime 0 seconds
    Sun Dec  1 21:09:24 2019
    Caught signal 6
    Traceback from 18323 ThreadId=0x7fd666adfb40
    AP_Interface::coreDumpChaser(UTsignalHandlerArg)
    AP_Interface::si_CrashHandler::chaser(UTsignalHandlerArg)
    signalCallback(UTsignalHandlerArg)
    UT_Signal::UT_ComboSignalHandler::operator()(int, siginfo_t*, void*) const
    UT_Signal::processSignal(int, siginfo_t*, void*)
    __funlockfile
    __GI_raise
    __GI_abort
    QMessageLogger::fatal(char const*, ...) const
    QGuiApplicationPrivate::createPlatformIntegration()
    QGuiApplicationPrivate::createEventDispatcher()
    QCoreApplicationPrivate::init()
    QGuiApplicationPrivate::init()
    QApplicationPrivate::init()
    QDialog::sizeHint() const
    QDialog::sizeHint() const
    __libc_start_main
    QDialog::sizeHint() const  
```
