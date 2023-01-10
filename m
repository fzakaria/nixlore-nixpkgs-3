From: "Waelwindows" <Waelwindows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Tue, 10 Jan 2023 22:46:12 +0000
Message-ID: <72220.c1377993707@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-1377993707
X-GitHub-Login: Waelwindows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `GRADLE_OPTS` workaround doesn't work anymore, at least not in my case. See [this repo](https://github.com/Waelwindows/florisboard/tree/zh-shape-layouts)

`GRADLE_OPTS` is set to the proper path, yet calling `gradle compileDebugSources` fails due to aapt2, however running `gradle compileDebugSources $GRADLE_OPTS` does work!

Perhaps gradle stopped respecting `GRADLE_OPTS`? It seems from the docs that it was supposed to forward args over to the JVM running the gradle daemon
