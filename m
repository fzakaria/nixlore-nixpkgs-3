From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot change UI language in firefox and thunderbird
Date: Sun, 24 Mar 2019 08:51:12 +0000
Message-ID: <30962.c475940106@nixpkgs.nixlore.dev>
In-Reply-To: <30962@nixpkgs.nixlore.dev>
References: <30962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30962#issuecomment-475940106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/58197
allows specifying locale via override:
firefox-bin-unwrapped = super.firefox-bin-unwrapped.override {systemLocale = "ja";};

in the future, this could be extended to respect supportedLocales,
e.g. by installing firefox for each supportedLocale and then
wrapping the binary in shell script and dispatching
on LANG env var

not as nice as just putting the gettext translations in the right place,
but probably the easiest sollution for now
