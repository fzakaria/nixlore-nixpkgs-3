From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll doesn't seem to work
Date: Wed, 20 Jun 2018 20:21:34 +0000
Message-ID: <42116.c398883794@nixpkgs.nixlore.dev>
In-Reply-To: <42116@nixpkgs.nixlore.dev>
References: <42116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42116#issuecomment-398883794
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ben0x539 First of all: Thanks for your report :)

I never noticed this because I was only using `jekyll serve` (that should work, at least if the site doesn't have any special dependencies).

The problem is that `jekyll new` seems to use `bundler` to install the dependencies and assumes that `bundler` is already installed on the system (e.g. via `gem install bundler jekyll` from the quick-start instructions on the website). But `bundler` itself isn't a dependency of `jekyll`, at least it's not in the [Gemfile](https://github.com/jekyll/jekyll/blob/v3.8.3/Gemfile) (I'm actually not that familiar with Ruby).

If I run `jekyll new my-awesome-site` I'm getting the following error message:
```
Running bundle install in /tmp/my-awesome-site...
jekyll 3.8.3 | Error:  No such file or directory - ruby
```

I'm actually not sure what to do here because running `bundler install` doesn't make much sense (IMO) with Nix(OS).

You could use `jekyll new --skip-bundle my-awesome-site` but if I then run `jekyll serve` it will result in the following error:
```
Configuration file: /tmp/my-awesome-site/_config.yml
jekyll 3.8.3 | Error:  The minima theme could not be found.
```

It would probably make sense to add the default theme as a dependency, but adding all common themes would most likely just result in a lot of unnecessary bloat.

It might make sense to add additional "use flags" like `withBundler` and `withDefaultTheme` but the implementation of that might be a bit problematic.
Anyway, I'm open for suggestions if you have any ideas :)
(If not we can just leave this issue open and I'll try to come up with something when I have more time.)
