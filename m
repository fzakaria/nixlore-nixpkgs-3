From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt4.8: segmentation fault 11 on macOS
Date: Thu, 05 Jan 2017 00:56:20 +0000
Message-ID: <21664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21664
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The GUI apps created by Qt48 don't seem to be working on macOS. I've had similar issues with packaged qt applications as well. It may be a problem with Qt48 but I don't see this issue reported upstream.

Here's the core dump:
```
Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       EXC_I386_GPFLT
Exception Note:        EXC_CORPSE_NOTIFY

Termination Signal:    Segmentation fault: 11
Termination Reason:    Namespace SIGNAL, Code 0xb
Terminating Process:   exc handler [0]

Thread 0 Crashed:: Dispatch queue: com.apple.main-thread
0   CoreFoundation                	0x000000010b870834 CFStringGetLength + 4
1   QtCore                        	0x00000001085d4561 QCFString::toQString(__CFString const*) + 49
2   QtCore                        	0x00000001085d4673 QCFString::operator QString() const + 67
3   QtGui                         	0x00000001087f5e21 QApplicationPrivate::appName() const + 289
4   QtGui                         	0x00000001087f6642 qt_init(QApplicationPrivate*, int) + 1730
5   QtGui                         	0x00000001088696bb QApplicationPrivate::construct() + 203
6   QtGui                         	0x00000001088699df QApplication::QApplication(int&, char**, bool, int) + 95
7   com.trolltech.assistant       	0x0000000108253c83 main + 243
8   com.trolltech.assistant       	0x000000010822d324 start + 52

Thread 1:: Dispatch queue: com.apple.root.utility-qos.overcommit
0   com.apple.LaunchServices      	0x00007fffc483c5a3 FSNodeCopyResourcePropertyForKey + 611
1   com.apple.LaunchServices      	0x00007fffc48858d1 FSNodeHasPackageBit + 64
2   com.apple.LaunchServices      	0x00007fffc4841030 _LSNodeIsPackage + 64
3   com.apple.LaunchServices      	0x00007fffc483fd68 _LSCopyInfoForNode + 491
4   com.apple.LaunchServices      	0x00007fffc483db44 prepareBasicFlags(_LSOnDemandContext&, FSNode*, __FileCache*, __CFString const*, __CFError**) + 270
5   com.apple.LaunchServices      	0x00007fffc483d8a2 LSPropertyProviderPrepareValues(__CFURL const*, __FileCache*, __CFString const* const*, void const**, long, void const*, __CFError**) + 502
6   com.apple.CoreServicesInternal	0x00007fffcef7c3b1 prepareValuesForBitmap(__CFURL const*, __FileCache*, _FilePropertyBitmap*, __CFError**) + 227
7   com.apple.CoreServicesInternal	0x00007fffcef7a069 _FSURLCopyResourcePropertyForKeyInternal(__CFURL const*, __CFString const*, void*, void*, __CFError**, unsigned char) + 199
8   com.apple.CoreFoundation      	0x00007fffc366b42e CFURLCopyResourcePropertyForKey + 238
9   com.apple.CoreFoundation      	0x00007fffc366b173 ____CFRunLoopSetOptionsReason_block_invoke_5 + 163
10  libdispatch.dylib             	0x00007fffd8bb1ef7 _dispatch_call_block_and_release + 12
11  libdispatch.dylib             	0x00007fffd8ba90b8 _dispatch_client_callout + 8
12  libdispatch.dylib             	0x00007fffd8bab072 _dispatch_root_queue_drain + 990
13  libdispatch.dylib             	0x00007fffd8baac47 _dispatch_worker_thread3 + 99
14  libsystem_pthread.dylib       	0x00007fffd8df6712 _pthread_wqthread + 1299
15  libsystem_pthread.dylib       	0x00007fffd8df61ed start_wqthread + 13

Thread 2:
0   libsystem_kernel.dylib        	0x00007fffd8d0e4e2 __workq_kernreturn + 10
1   libsystem_pthread.dylib       	0x00007fffd8df6791 _pthread_wqthread + 1426
2   libsystem_pthread.dylib       	0x00007fffd8df61ed start_wqthread + 13

Thread 3:
0   libsystem_kernel.dylib        	0x00007fffd8d0e4e2 __workq_kernreturn + 10
1   libsystem_pthread.dylib       	0x00007fffd8df65fe _pthread_wqthread + 1023
2   libsystem_pthread.dylib       	0x00007fffd8df61ed start_wqthread + 13

Thread 0 crashed with X86 Thread State (64-bit):
  rax: 0x0000000108739ea8  rbx: 0x3230c04c1082c495  rcx: 0x0000000000000000  rdx: 0x00000000000ed290
  rdi: 0x3230c04c1082c495  rsi: 0x3230c04c1082c495  rbp: 0x00007fff579d6170  rsp: 0x00007fff579d6170
   r8: 0x0000000000000003   r9: 0x0000000000000000  r10: 0x0000000114070100  r11: 0x00000001085d4630
  r12: 0x16b831a6fc7800f1  r13: 0x00007fc19ec097a0  r14: 0x00007fff579d61d8  r15: 0x00007fff579d61d8
  rip: 0x000000010b870834  rfl: 0x0000000000010206  cr2: 0x0000000109202a7e
```
### Steps to reproduce
```
$ `nix-build '<nixpkgs>' -A qt48 --no-out-link`/bin/Assistant.app/Contents/MacOS/Assistant
segmentation fault: 11
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS Sierra 10.11.2
* Nix version: (run `nix-env --version`)
1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03pre98070.2c28854

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21664
