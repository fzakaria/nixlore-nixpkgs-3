From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Tue, 08 Dec 2026 09:05:33 +0000
Message-ID: <598884.c7511806514@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#issuecomment-7511806514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208090533.4awJdtUWBLUuYiQu31HIjZy4VOeiLDNXmdMhpMMtDzY@z>

> I decided to add a `--skip` instead of a `fetchpatch`, this way we don't have to deal with upstream updates until necessary.

Please use fetchpatch instead.  That way, when the upstream merges the PR, the build would fail.  `--skip` would only saliently skip even when the upstream has fixed the issue.
