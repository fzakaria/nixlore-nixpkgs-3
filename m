From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 28 Feb 2020 11:19:52 +0000
Message-ID: <76420.c592470202@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-592470202
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see,

it seems like it is correct that the `which flutter` path diverges, however, if you run `flutter doctor -v` there should be an output like this referencing the `-unwrapped` dir: `executing: [/nix/store/h18pjx9j99gm38mr1jbnl1xnl09l7nk3-flutter-stable-1.12.13+hotfix.8-unwrapped/]`

So `android-studio 3.5.0` is compatible with `flutter` version `1.12.13+hotfix.8`, so the issue is most likely not related to https://github.com/flutter/flutter/pull/46260 (would have been my next question) 🤔 

Just for reference, I am using the [here](https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-578422986) mentioned `nix-shell` configuration and starting android-studio from within the `nix-shell`.
