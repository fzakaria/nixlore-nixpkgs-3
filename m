From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sun, 15 Dec 2019 04:40:34 +0000
Message-ID: <36759.c565777552@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-565777552
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and by the way, I'm pretty sure the `flutter doctor` crash outside android studio is a bug in upstream. 
https://github.com/flutter/flutter/blob/e58dc16d7bec7199190f1408667e24e38328cc3b/packages/flutter_tools/lib/src/android/android_studio.dart#L299
They do have failure case for failing to detect java version. So a try catch block around that line should make it fail gracefully.
The flutter tool would then look at `JAVA_HOME` (among other things) to find the `java` executable. [(refer)](https://github.com/flutter/flutter/blob/e58dc16d7bec7199190f1408667e24e38328cc3b/packages/flutter_tools/lib/src/android/android_sdk.dart#L540)
