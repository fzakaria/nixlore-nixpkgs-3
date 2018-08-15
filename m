From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Wed, 15 Aug 2018 15:02:53 +0000
Message-ID: <36759.c413226172@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-413226172
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to get flutter working. I downloaded the latest beta version that was offered in the manual. I can install the package without much hassle.

The problem I am running into is that it tries to lock a file within the nix store.

The expression I hacked together is:
```nix
{ stdenv, fetchurl }:
stdenv.mkDerivation {
  name = "flutter-0.5.1beta";
  src = fetchurl {
    url = https://storage.googleapis.com/flutter_infra/releases/beta/linux/flutter_linux_v0.5.1-beta.tar.xz;
    sha256 = "1fiw66fzdbp60fcb0hwa1ckrf90k1vmv5gsp8zjrdkmww0ka0rmc";
  };

  buildPhase = null;

  installPhase = ''
    mkdir $out
    cp -avr . $out
    find $out/bin/ -executable -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
  '';
}
```
The error I am getting is:

## command

flutter help

## exception

FileSystemException: FileSystemException: Cannot open file, path = '/nix/store/41sfdaid5gl4v5a0lyaxl1wpr8y5phs0-flutter-0.5.1beta/bin/cache/lockfile' (OS Error: Read-only file system, errno = 30)
```
#0      _File.open.<anonymous closure> (dart:io/file_impl.dart:368)
#1      _rootRunUnary (dart:async/zone.dart:1134)
#2      _CustomZone.runUnary (dart:async/zone.dart:1031)
#3      _FutureListener.handleValue (dart:async/future_impl.dart:129)
#4      Future._propagateToListeners.handleValueCallback (dart:async/future_impl.dart:633)
#5      Future._propagateToListeners (dart:async/future_impl.dart:662)
#6      Future._completeWithValue (dart:async/future_impl.dart:477)
#7      Future._asyncComplete.<anonymous closure> (dart:async/future_impl.dart:507)
#8      _rootRun (dart:async/zone.dart:1126)
#9      _CustomZone.run (dart:async/zone.dart:1023)
#10     _CustomZone.bindCallback.<anonymous closure> (dart:async/zone.dart:949)
#11     _microtaskLoop (dart:async/schedule_microtask.dart:41)
#12     _startMicrotaskLoop (dart:async/schedule_microtask.dart:50)
#13     _runPendingImmediateCallback (dart:isolate-patch/dart:isolate/isolate_patch.dart:113)
#14     _RawReceivePortImpl._handleMessage (dart:isolate-patch/dart:isolate/isolate_patch.dart:166)
```
## flutter doctor
```
encountered exception: ProcessException: No such file or directory
  Command: /nix/store/cl4cn7h2aqj0n82pss172ygnx7vjc387-android-studio-3.1.3.0/jre/bin/java -version

#0      _ProcessImpl._runAndWait (dart:io-patch/process_patch.dart:485)
#1      _runNonInteractiveProcessSync (dart:io-patch/process_patch.dart:631)
#2      Process.runSync (dart:io-patch/process_patch.dart:66)
#3      LocalProcessManager.runSync (package:process/src/interface/local_process_manager.dart:83)
#4      AndroidStudio._init (package:flutter_tools/src/android/android_studio.dart:253)
#5      new AndroidStudio (package:flutter_tools/src/android/android_studio.dart:34)
#6      new AndroidStudio.fromHomeDot (package:flutter_tools/src/android/android_studio.dart:76)
#7      AndroidStudio._allLinuxOrWindows (package:flutter_tools/src/android/android_studio.dart:204)
#8      AndroidStudio.allInstalled (package:flutter_tools/src/android/android_studio.dart:137)
#9      AndroidStudioValidator.allValidators (package:flutter_tools/src/android/android_studio_validator.dart:20)
#10     _DefaultDoctorValidatorsProvider.validators (package:flutter_tools/src/doctor.dart:55)
#11     Doctor.validators (package:flutter_tools/src/doctor.dart:80)
#12     Doctor.startValidatorTasks (package:flutter_tools/src/doctor.dart:87)
#13     Doctor.diagnose (package:flutter_tools/src/doctor.dart:145)
<asynchronous suspension>
#14     _doctorText.<anonymous closure> (package:flutter_tools/runner.dart:194)
#15     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:142)
<asynchronous suspension>
#16     _rootRun (dart:async/zone.dart:1126)
#17     _CustomZone.run (dart:async/zone.dart:1023)
#18     runZoned (dart:async/zone.dart:1501)
#19     AppContext.run (package:flutter_tools/src/base/context.dart:141)
<asynchronous suspension>
#20     _doctorText (package:flutter_tools/runner.dart:193)
<asynchronous suspension>
#21     _createLocalCrashReport (package:flutter_tools/runner.dart:171)
<asynchronous suspension>
#22     _handleToolError (package:flutter_tools/runner.dart:126)
<asynchronous suspension>
#23     run.<anonymous closure> (package:flutter_tools/runner.dart:63)
<asynchronous suspension>
#24     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:142)
<asynchronous suspension>
#25     _rootRun (dart:async/zone.dart:1126)
#26     _CustomZone.run (dart:async/zone.dart:1023)
#27     runZoned (dart:async/zone.dart:1501)
#28     AppContext.run (package:flutter_tools/src/base/context.dart:141)
<asynchronous suspension>
#29     runInContext (package:flutter_tools/src/context_runner.dart:43)
<asynchronous suspension>
#30     run (package:flutter_tools/runner.dart:50)
#31     main (package:flutter_tools/executable.dart:49)
<asynchronous suspension>
#32     main (file:///b/build/slave/Linux_Flutter_Packaging/build/archive/flutter/packages/flutter_tools/bin/flutter_tools.dart:8)
#33     _startIsolate.<anonymous closure> (dart:isolate-patch/dart:isolate/isolate_patch.dart:277)
#34     _RawReceivePortImpl._handleMessage (dart:isolate-patch/dart:isolate/isolate_patch.dart:165)
```
