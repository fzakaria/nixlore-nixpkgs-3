From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: disable flakey memory tests
Date: Sun, 27 Oct 2019 23:13:09 +0000
Message-ID: <72039.c546745027@nixpkgs.nixlore.dev>
In-Reply-To: <72039@nixpkgs.nixlore.dev>
References: <72039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72039#issuecomment-546745027
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Disabling the install check](https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-546612758) is the workaround I've applied locally to make the build succeed, and perhaps that'd be the right thing to do here, at least until the root cause gets fixed.

It's perhaps a bit rigorous, but given that the failures occur in various completely unrelated tests, I'm not sure there are any other options - it looks to me like the problem is in how the tests get run (unintentional concurrency?), not in any one specific test, and so any non-concurrency-safe test might fail.
