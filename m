From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 12 Apr 2020 23:26:40 +0000
Message-ID: <85026.c612691653@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-612691653
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! It's tricky, but interesting :) With my latest push you should be able to override both packages and configuration flags, since I've made packages arguments of `generic`. It does a fair bit of restructuring, but I think it's for the better anyway. With it the following should work:

```nix
php.override {
  version = "7.4.3";
  sha256 = "wVF7pJV4+y3MZMc6Ptx21PxQfEp6xjmYFYTMfTtMbRQ=";
  fpmSupport = false;
  valgrind = valgrind-light;
}
```

```nix
(php.withExtensions (e: php.enabledExtensions ++ [ e.imagick ])).override {
  fpmSupport = false;
}
```

I also reworked the way currently enabled extensions are handled - they're now an argument of the anonymous function fed to `withExtensions` / `buildEnv`, which means:
 - You always get the right version of the list of currently enabled extensions
 - It's less verbose, but (hopefully) easier to get right
 - Invocations chain
 - It works well with overridden PHP packages - you always get the correct versions of extensions

As a contrived example of what's possible, you can add ImageMagick, then override the version and disable fpm, and lastly remove the `zip` extension like this:

```nix
((php.withExtensions (enabled: all: enable ++ [ all.imagick ])).override {
  version = "7.4.3";
  sha256 = "wVF7pJV4+y3MZMc6Ptx21PxQfEp6xjmYFYTMfTtMbRQ=";
  fpmSupport = false;
}).withExtensions (enabled: all: lib.filter (e: e != all.zip) enabled)
```

Note that a large portion of the diff is whitespace changes, so you'll probably want to view it with `Hide whitespace changes` checked.
