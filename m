From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.88 -> 79.0.3945.117
Date: Wed, 22 Jan 2020 03:58:32 +0000
Message-ID: <77299.c576996824@nixpkgs.nixlore.dev>
In-Reply-To: <77299@nixpkgs.nixlore.dev>
References: <77299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77299#issuecomment-576996824
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How's the situation currently on master?

`chromium` and `chromiumBeta` both refer to version 79. `chromiumDev` refers to version 80. Testing on aarch64: all of them work (briefly tested by loading a few pages).

I don't think we should delay the upgrade to `chromium` for the sole case of aarch64+chromiumDev.

@ivan 

> `chromium` works fine on x86_64 but I haven't tested the other 5 things, please test.

Just to eliminate ambiguity, what are the 5 other things that need testing here?

From reading this thread, I think the status of this PR is:

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromium | ✅ | @ivan |
| x86_64 | chromiumBeta | ? | ? |
| x86_64 | chromiumDev | ? | ? |
| x86_64 | google-chrome | ✅ | @primeos |
| x86_64 | google-chrome-beta | ✅ | @primeos |
| x86_64 | google-chrome-dev | ❌ | @primeos |
| aarch64 | chromium | ✅ | @thefloweringash |
| aarch64 | chromiumBeta | ✅ | @thefloweringash |
| aarch64 | chromiumDev | ❌ | @thefloweringash |
