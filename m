From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 28 Feb 2020 09:49:14 +0000
Message-ID: <76420.c592435568@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-592435568
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the hints :)

>`which flutter` is producing the same output as android-studio?

nope - `which flutter` points to `/nix/store/m7gjvr9543vhrxgg73pv4kdk1zg58gr2-flutter-stable-1.12.13+hotfix.5/bin/flutter`, while android-studio uses the flutter binary from -unwrapped (see full path above)

I tried running `flutter doctor` from the -unwrapped directory, here's the output:

```
## exception

ProcessException: ProcessException: No such file or directory
  Command: /nix/store/vds671i44db3m4wi9qnklld7g1snmm3y-android-studio-stable-3.5.0.21-unwrapped/jre/bin/java -version

#0      _ProcessImpl._runAndWait (dart:io-patch/process_patch.dart:498:7)
#1      _runNonInteractiveProcessSync (dart:io-patch/process_patch.dart:643:18)
#2      Process.runSync (dart:io-patch/process_patch.dart:68:12)
#3      LocalProcessManager.runSync (package:process/src/interface/local_process_manager.dart:93:20)
#4      _DefaultProcessUtils.runSync (package:flutter_tools/src/base/process.dart:368:50)
#5      AndroidStudio._init (package:flutter_tools/src/android/android_studio.dart:299:45)
#6      new AndroidStudio (package:flutter_tools/src/android/android_studio.dart:40:5)
#7      new AndroidStudio.fromHomeDot (package:flutter_tools/src/android/android_studio.dart:97:14)
#8      AndroidStudio._allLinuxOrWindows (package:flutter_tools/src/android/android_studio.dart:243:54)
#9      AndroidStudio.allInstalled (package:flutter_tools/src/android/android_studio.dart:174:40)
#10     AndroidStudioValidator.allValidators (package:flutter_tools/src/android/android_studio_validator.dart:20:55)
#11     _DefaultDoctorValidatorsProvider.validators (package:flutter_tools/src/doctor.dart:67:33)
#12     Doctor.validators (package:flutter_tools/src/doctor.dart:145:46)
#13     Doctor.startValidatorTasks (package:flutter_tools/src/doctor.dart:151:39)
#14     Doctor.diagnose (package:flutter_tools/src/doctor.dart:252:41)
#15     DoctorCommand.runCommand (package:flutter_tools/src/commands/doctor.dart:59:39)
```

*however*, it doesn't exit with exit code 139, and actually does produce output, which it doesn't when called from android studio. Also, `flutter doctor` from the not unwrapped dir works just fine and finds android-studio correctly.

I cleaned up and updated (1909 nixos) as well I could. Android Studio behaves the same in a lorri-managed dir, as well as nix-shell (mkShell that includes just flutter + android-studio packages)
