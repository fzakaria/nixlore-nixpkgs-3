From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Houdini 17.0.352 crashes on startup
Date: Tue, 13 Aug 2019 00:04:50 +0000
Message-ID: <66544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66544
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Houdini 17.0.352 cannot start:
```
Qt Warn: QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled
28967: Fatal error: Segmentation fault (sent by pid -16)
Crash log saved to /tmp/houdini_temp/crash.untitled.jon_28967_log.txt
sh: xmessage: command not found
```
Crash log is below.

**To Reproduce**
Steps to reproduce the behavior:
1. Download the specified tar.gz and add it to the store via `nix-prefetch-url`
2. Install, `nix-env -iA nixos.houdini`
3. Run, add default apprentice license
4. It crashed. Further attempts to run will immediately crash

**Expected behavior**
Start Houdini normally.

**Additional context**
```
Crash report from jon; Houdini FX Version 17.0.352 [linux-x86_64-gcc6.3]
Uptime 0 seconds
Mon Aug 12 18:50:13 2019
Caught signal 11

Traceback from 28497 ThreadId=0x7f0ebdb66c00
AP_Interface::coreDumpChaser(UTsignalHandlerArg) <libHoudiniUI.so>
AP_Interface::si_CrashHandler::chaser(UTsignalHandlerArg) <libHoudiniUI.so>
signalCallback(UTsignalHandlerArg) <libHoudiniUT.so>
UT_Signal::UT_ComboSignalHandler::operator()(int, siginfo_t*, void*) const <libHoudiniUT.so>
UT_Signal::processSignal(int, siginfo_t*, void*) <libHoudiniUT.so>
__funlockfile <libpthread.so.0>
RE_RenderFlush::pushMatrix(bool, RE_MatrixMode) <libHoudiniUI.so>
UI_Window::beginContext() <libHoudiniUI.so>
UI_Window::clearWindow(UT_Color const&) <libHoudiniUI.so>
UI_Window::doRedrawSubclass() <libHoudiniUI.so>
UI_Window::doRedraw() <libHoudiniUI.so>
UI_Queue::doWindowRedraws() <libHoudiniUI.so>
UI_Queue::processNextEvent() <libHoudiniUI.so>
UI_Queue::drain() <libHoudiniUI.so>
UI_Queue::drainEvents(bool, bool) <libHoudiniUI.so>
OPUI_MainApp::loadFilesAfterUiOpen(UI_Event*) <libHoudiniAPPS2.so>
UI_Queue::processNextEvent() <libHoudiniUI.so>
UI_Queue::drain() <libHoudiniUI.so>
UI_Queue::eventLoop() <libHoudiniUI.so>
main <libHoudiniUI.so>
__libc_start_main <libc.so.6>
main <houdini-bin>
```
**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.03.173251.56d94c8c69f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(jon): `"home-manager-19.03, nixos-unstable-small-19.09pre188235.6446e7e7ace"`
 - channels(root): `"nixos-19.03.173251.56d94c8c69f, nixos-unstable-19.09pre188228.52f3c28df23"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66544
