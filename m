From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Wed, 01 Feb 2017 11:42:49 +0000
Message-ID: <20871.c276637355@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-276637355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/etc` thing is a more general question.  I was thinking of it lately (when adding knot-resolver service) and in the end I put the generated file into `/etc/`, so that people can more easily discover the current configuration.  I prefer to conform to what most distros use *unless* I see some clear advantage in doing things differently ([least surprise](https://en.wikipedia.org/wiki/Principle_of_least_astonishment)); and I can't see any here ATM, as `/etc/` is supposed to be switched at once with `/run/current-system`.
