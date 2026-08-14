From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Fri, 14 Aug 2026 06:37:02 +0000
Message-ID: <506145.c5290302229@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#issuecomment-5290302229
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260814063702.kE9Ag8AgyLjsvNqeqUZTBfKDOZ6_wdzKnMW7Qg0imec@z>

Thanks for the ping @yzhou216, just received the review bot notification this morning! :)

`aarch64-darwin` failed because of networking-related tests in `click-extra`. So I borrow the `_darwinAllowLocalNetworking = true` workaround that `pytest-httpserver` itself use in `nixpkgs`.

Also used the opportunity to upgrade all package version and rebase on top of `master`.
