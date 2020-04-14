From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 14 Apr 2020 10:17:42 +0000
Message-ID: <76420.c613353396@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-613353396
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tgunnoe
just tried your example and indeed it does not work. however, I think this is more a problem with the androidsdk, in particular with `sdkmanager`. Running `sdkmanager --licenses` returns `Error: Unknown argument --licenses`, which is the same error `flutter-beta doctor --android-licenses` gives me. So `flutter` is just passing the argument to the `sdkmanager`.

By removing the `androidsdk_9_0` stuff from your example, everything seems to work as expected
