From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 27 Dec 2019 18:00:20 +0000
Message-ID: <76420.c569317176@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-569317176
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `flutter packages get` on an existing project (copied from another machine) gets me this error:
```
$ flutter packages get      
Could not parse "1.12.13+hotfix.51.12.13+hotfix.5".                     
package:pub_semver/src/version.dart 116:7                                           new Version.parse
package:pub/src/sdk/flutter.dart 29:17                                              FlutterSdk.version
package:pub/src/solver/package_lister.dart 413:53                                   PackageLister._matchesSdkConstraint
package:pub/src/solver/package_lister.dart 200:14                                   PackageLister.incompatibilitiesFor
===== asynchronous gap ===========================                      
package:pub/src/solver/version_solver.dart 386:42                                   VersionSolver._choosePackageVersion
===== asynchronous gap ===========================                      
package:pub/src/solver/version_solver.dart 97:22                                    VersionSolver.solve
===== asynchronous gap ===========================                      
package:pub/src/solver.dart 35:10                                                   resolveVersions.<fn>
package:pub/src/log.dart 378:18                                                     progress
package:pub/src/solver.dart 32:10                                                   resolveVersions
package:pub/src/entrypoint.dart 217:24                                              Entrypoint.acquireDependencies
package:pub/src/command/get.dart 41:23                                              GetCommand.run
package:args/command_runner.dart 197:27                                             CommandRunner.runCommand
package:pub/src/command_runner.dart 171:39                                          PubCommandRunner.runCommand.<fn>
dart:async                                                                          new Future.sync
package:pub/src/utils.dart 109:12                                                   captureErrors.<fn>
dart:async                                                                          runZoned
package:pub/src/utils.dart 126:5                                                    captureErrors
package:pub/src/command_runner.dart 171:13                                          PubCommandRunner.runCommand
===== asynchronous gap ===========================                      
package:pub/src/command_runner.dart 119:11                                          PubCommandRunner.run
/b/s/w/ir/cache/builder/src/third_party/dart/third_party/pkg/pub/bin/pub.dart 8:22  main
This is an unexpected error. Please run                                 
                                                                        
    pub --trace '--verbosity=warning' get --no-precompile               
                                                                        
and include the logs in an issue on https://github.com/dart-lang/pub/issues/new
Running "flutter pub get" in app...                                     
pub get failed (65; and include the logs in an issue on https://github.com/dart-lang/pub/issues/new)
```
Is this an issue with my setup or an issue with the packaged version?

I've put flutter in my `configuration.nix` and installed it in my user env.
