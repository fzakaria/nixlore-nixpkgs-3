From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gitlab: 12.1.6 -> 12.2.3
Date: Sun, 01 Sep 2019 16:44:15 +0000
Message-ID: <67770.c526935174@nixpkgs.nixlore.dev>
In-Reply-To: <67770@nixpkgs.nixlore.dev>
References: <67770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67770#issuecomment-526935174
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin there still seems to be something broken in how gitaly's `gitaly_server.rb` tries to `require gitaly`:

```
gitlab# [  148.646198] gitaly[673]: time="2019-09-01T16:39:53Z" level=info msg="/nix/store/wyjk1ljp9a5aadiswgir3hii8wa681fq-gitaly-1.59.2-ruby/lib/gitaly_server.rb:2:in `require': cannot load such file -- gitaly (LoadError)" supervisor.args="[bundle exec 
bin/ruby-cd /var/gitlab/state/home /nix/store/wyjk1ljp9a5aadiswgir3hii8wa681fq-gitaly-1.59.2-ruby/bin/gitaly-ruby 673 /tmp/gitaly-ruby371089635/socket.0]" supervisor.name=gitaly-ruby.0
```
