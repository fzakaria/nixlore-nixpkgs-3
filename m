From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-ui: fix build
Date: Wed, 30 May 2018 01:28:24 +0000
Message-ID: <41239.c393000879@nixpkgs.nixlore.dev>
In-Reply-To: <41239@nixpkgs.nixlore.dev>
References: <41239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41239#issuecomment-393000879
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not evaluated if #35602 fixes the issue.

No, probably not, because I'm using that as well and with my latest rebase on `release-17.09`, I got the dreaded

```
Bundler will use `/tmp/nix-build-consul-ui-1.0.6.drv-0/bundler/home/root' as your home directory temporarily.
There was an error while trying to write to `/homeless-shelter/.gem/ruby/2.3.0`.
It is likely that you need to grant write permissions for that path.
make: *** [GNUmakefile:10: dist] Error 23
builder for '/nix/store/4h756nkxbn2fl4nzvqaflf2nnpx56hzx-consul-ui-1.0.6.drv' failed with exit code 2
```

After some significant confusion I figured out that the culprit is this in consul:

https://github.com/hashicorp/consul/blob/9a494b5fb9c86180a5702e29c485df1507a47198/ui/scripts/dist.sh#L18

```
bundle check >/dev/null 2>&1 || bundle install
```

First they hide all errors (like missing dependencies). Then call `bundle install` which fails because writing to `HOME=/homeless-shelter` is forbidden.

I really think we should patch that line out in nix or ask upstream to do it, because the ` >/dev/null 2>&1` hides the very helpful actual error message

```
The following gems are missing
* libv8 (3.16.14.15)
```

I also had some big trouble finding out how to fix that as it isn't really documented for `consul-ui`.

The trick (which you obviously know given the PR, so I'm writing this mainly for myself and others) is to do what it says on https://nixos.org/nixpkgs/manual/#sec-language-ruby, but in the `ui` subdir of the consul source and then to copy the files `gemset.nix Gemfile Gemfile.lock` created by that process into `pkgs/servers/consul`.

Not obvious at all. I think we should (in `pkgs/servers/consul`) create a README file that explains that, or a script that does that.
