From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Sat, 25 Oct 2014 22:44:37 +0000
Message-ID: <2745.c60500031@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-60500031
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I followed the packaging style for redmine. I have something that builds in https://github.com/teh/nixpkgs/tree/gitlab but I can't make it run. gitlab doesn't start with the error
```
I, [2014-10-26T00:40:28.990532 #16523]  INFO -- : Refreshing Gem list
/var/gitlab/state/config/initializers/1_settings.rb:108:in `<top (required)>': uninitialized constant Gitlab::VisibilityLevel (NameError)
    from /nix/store/y38ha2619n80lgb8r2cbz3mxyljd80m6-gitlab-7.4.2/share/gitlab/vendor/bundle/ruby/1.9.1/gems/railties-4.1.1/lib/rails/engine.rb:648:in `block in load_config_initializer'
```
I've spent a while trying to debug that but I'm still stuck in layers of rails magic. If anyone has any experience with this I'd love to get some help :)
