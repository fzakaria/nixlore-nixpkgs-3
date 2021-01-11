From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Mon, 11 Jan 2021 15:35:55 +0000
Message-ID: <78810.c758028338@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-758028338
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when building:
```
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/2ysdwqd7a3ahp7dmwqxgizry3zpxfqx1-bcrypt-3.1.16.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/asnccd5av7zqnhnxkx08yahylkfakg11-ruby2.7.2-bcrypt-3.1.16/lib/ruby/gems/2.7.0/gems/bcrypt-3.1.16/ext/mri
/nix/store/sxvw9ja9i1ndxslrbkird76m3jsamjsg-ruby-2.7.2/bin/ruby -I /nix/store/sxvw9ja9i1ndxslrbkird76m3jsamjsg-ruby-2.7.2/lib/ruby/2.7.0 -r ./siteconf20210111-8-3yq1qn.rb extconf.rb
creating Makefile

current directory: /nix/store/asnccd5av7zqnhnxkx08yahylkfakg11-ruby2.7.2-bcrypt-3.1.16/lib/ruby/gems/2.7.0/gems/bcrypt-3.1.16/ext/mri
make "DESTDIR=" clean
current directory: /nix/store/asnccd5av7zqnhnxkx08yahylkfakg11-ruby2.7.2-bcrypt-3.1.16/lib/ruby/gems/2.7.0/gems/bcrypt-3.1.16/ext/mri
make "DESTDIR="
make failedNo such file or directory - make "DESTDIR="

Gem files will remain installed in /nix/store/asnccd5av7zqnhnxkx08yahylkfakg11-ruby2.7.2-bcrypt-3.1.16/lib/ruby/gems/2.7.0/gems/bcrypt-3.1.16 for inspection.
Results logged to /nix/store/asnccd5av7zqnhnxkx08yahylkfakg11-ruby2.7.2-bcrypt-3.1.16/lib/ruby/gems/2.7.0/extensions/x86_64-linux/2.7.0/bcrypt-3.1.16/gem_make.out
```
Nothing I've tried is able to reproduce this other than just building the ruby-bcrypt derivation. breakpointHook works, but I can't find any more details on the issue anywhere in the filesystem.
