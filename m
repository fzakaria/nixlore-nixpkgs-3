From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 17.0.352 -> 17.5.327
Date: Mon, 02 Dec 2019 09:23:17 +0000
Message-ID: <67983.c560308215@nixpkgs.nixlore.dev>
In-Reply-To: <67983@nixpkgs.nixlore.dev>
References: <67983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67983#issuecomment-560308215
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.makeLibraryPath [
                          nss nspr expat libxcb libXScrnSaver pciutils libpciaccess #xorg
                          libglvnd
                          cairo libdrm wayland  wayland-protocols  openssl libffi
                          libomxil-bellagio libva-minimal libva flex libelf libvdpau
                          mesa mesa_glu
                          vaapiIntel libvdpau-va-gl vaapiVdpau intel-ocl
                          # add houdini-18

...
**I'd like to houdini-18.**

--------------------------
ERROR:
Crash report; Unknown App Version 18.0.287 [linux-x86_64-gcc6.3]
Uptime 0 seconds
Sun Dec  1 22:37:28 2019
Caught signal 6

Traceback from 5757 ThreadId=0x74ee21626b40
AP_Interface::coreDumpChaser(UTsignalHandlerArg) <libhoudiniui.so>
AP_Interface::si_CrashHandler::chaser(UTsignalHandlerArg) <libhoudiniui.so>
signalCallback(UTsignalHandlerArg) <libhoudiniut.so>
UT_Signal::UT_ComboSignalHandler::operator()(int, siginfo_t*, void*) const <libhoudiniut.so>
UT_Signal::processSignal(int, siginfo_t*, void*) <libhoudiniut.so>
__funlockfile <libpthread.so.0>
__GI_raise <libc.so.6>
__GI_abort <libc.so.6>
QMessageLogger::fatal(char const*, ...) const <libqt5core.so.5>
QGuiApplicationPrivate::createPlatformIntegration() <libqt5gui.so.5>
QGuiApplicationPrivate::createEventDispatcher() <libqt5gui.so.5>
QCoreApplicationPrivate::init() <libqt5core.so.5>
QGuiApplicationPrivate::init() <libqt5gui.so.5>
QApplicationPrivate::init() <libqt5widgets.so.5>
QDialog::sizeHint() const <hkey-bin>
QDialog::sizeHint() const <hkey-bin>
__libc_start_main <libc.so.6>
QDialog::sizeHint() const
