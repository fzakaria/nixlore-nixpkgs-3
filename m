From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales equivalent on OSX
Date: Tue, 04 Oct 2016 17:50:30 +0000
Message-ID: <11125.c251461692@nixpkgs.nixlore.dev>
In-Reply-To: <11125@nixpkgs.nixlore.dev>
References: <11125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11125#issuecomment-251461692
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude: I'm currently fixing pandas on darwin, which has the line `++ optional isDarwin pkgs.darwin.locale; # provides the locale command`
But actually if I try to run

```
nix-shell -p darwin.locale --pure --run "locale"
```

I get `locale: command not found`. Did this `darwin.locale` ever work, as you mention:

> The darwin locales package **will** be added to nixpkgs as part of the sandbox-profiles branch
