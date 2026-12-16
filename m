From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 2.1.0 -> 2.1.1
Date: Wed, 16 Dec 2026 22:16:47 +0000
Message-ID: <603276.c7787565697@nixpkgs.nixlore.dev>
In-Reply-To: <603276@nixpkgs.nixlore.dev>
References: <603276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603276#issuecomment-7787565697
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j0hax Thanks for the PR!

Changes look good.

I ran nixpkgs-review locally on x86_64 and ran the NixOS tests.

I'm not even going to attempt running tests on aarch64 anymore.

I deployed to my aarch64 server and everything seems to have started fine.  I checked sending and receiving messages through NeoChat on desktop and Element X on Android.

I'm seeing some warnings like below, but they don't seem to be causing any problems.

```
Dec 16 22:10:55 nur-apr-app2 tuwunel[788]: 2026-12-16T22:10:55.954463Z  WARN push{user_id="@scvalex:abstractbinary.org" pushkey="https://unifiedpush.kde.org/MAYBEASECRETKEY?up=1" events=1}: tuwunel_service::pusher::request: Push gateway URL carries a query string or fragment, which is not supported; the notification path is appended after it gateway_host="unifiedpush.kde.org" has_query=true has_fragment=false
Dec 16 22:10:55 nur-apr-app2 tuwunel[788]: 2026-12-16T22:10:55.965232Z  WARN tuwunel_service::sending::sender::wake: Push transaction failed user_id=@scvalex:abstractbinary.org pushkey=https://unifiedpush.kde.org/MAYBEASECRETKEY?up=1 streak=2 retry_in_seconds=919 chain=Push gateway https://unifiedpush.kde.org/_matrix/push/v1/notify?up=1 returned unsuccessful HTTP response: 413 Payload Too Large
```
