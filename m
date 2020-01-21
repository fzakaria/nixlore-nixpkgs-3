From: "inexcode" <inexcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 21 Jan 2020 11:58:25 +0000
Message-ID: <76420.c576649770@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-576649770
X-GitHub-Login: inexcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue as @kolaente had, running `flutter pub get` gives the same output.
```
Could not parse "1.12.13+hotfix.51.12.13+hotfix.5".                     
package:pub_semver/src/version.dart 116:7                                           new Version.parse
package:pub/src/sdk/flutter.dart 29:17                                              FlutterSdk.version
package:pub/src/solver/package_lister.dart 413:53                                   PackageLister._matchesSdkConstraint                                                                                           
package:pub/src/solver/package_lister.dart 291:40                                   PackageLister._checkSdkConstraint.allowsSdk                                                                                   
package:pub/src/solver/package_lister.dart 293:18                                   PackageLister._checkSdkConstraint                                                                                             
===== asynchronous gap ===========================                      
...
```
Cleaning up the project didn't help, but I've figured out that it starts to crash whenever I add `bloc` or `moor_flutter` as a dependency into my project.
