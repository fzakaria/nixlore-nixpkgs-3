From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Thu, 06 Feb 2020 22:21:41 +0000
Message-ID: <30864.c583139876@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-583139876
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mlocate’s `updatedb` doesn’t have a `--localuser` option like findutils’ `updatedb` does. Therefore, the NixOS module *ignores* `services.locate.localuser` when using mlocate (#26191). It prints a warning to indicate that your expectation has been violated.

The `mlocate` group is there so that the mlocate `locate` binary can be setgid `mlocate` rather than setuid `root`.

Given that mlocate is designed with an `updatedb` that indexes everything and a `locate` that only shows you your own files, there doesn’t seem to be much point in running mlocate’s `updatedb` as another user. If you want that, why not switch back to findutils?
