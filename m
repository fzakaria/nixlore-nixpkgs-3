From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add 1.6 compiler and packages
Date: Thu, 18 Feb 2016 00:48:16 +0000
Message-ID: <13084.c185481124@nixpkgs.nixlore.dev>
In-Reply-To: <13084@nixpkgs.nixlore.dev>
References: <13084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13084#issuecomment-185481124
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure seems to be harmless, and disabling the test gets me a bunch further.
However, there's a lot of `ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file`, and the `misc/cgo/stdio` tests are failing, which might be because that warning shows up in the `go run` output (?)
