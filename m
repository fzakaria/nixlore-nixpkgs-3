From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Thu, 20 Jun 2019 15:27:32 +0000
Message-ID: <63532.c504071296@nixpkgs.nixlore.dev>
In-Reply-To: <63532@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#issuecomment-504071296
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I've pushed the repair of the `installCheck` and the python3 update. I'm currently running the `bazel.passthru.tests` I was unaware of.

Offline you suggested that I refactor the `installCheck` to move it to the `baze.passthru.tests`. I suggest to postpone this refactor, because I think that the important task is to get a working bazel back in nixpkgs.

But I totally agree that later we may move all the tests in `bazel.passthru.tests`, set it as an always run / fixed output derivation. This will enable network access and allows us to get ride of most hacks.
