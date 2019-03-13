From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Wed, 13 Mar 2019 23:05:30 +0000
Message-ID: <55636.c472640467@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#issuecomment-472640467
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inlining the patches, which happens from 7297606ff7b to b7b4c44177e, makes the cache fail. Is that supposed to be that way? I don't entirely know why or should it be that way.
Here's the nix-diff of ruby_2_3 instantiations:

```- /nix/store/hmahp4r6gdryd5krp7qyq148x51mhacz-ruby-2.3.8.drv:{out}
+ /nix/store/8738cn2080gjc66k3clg7ddjafgfiqa7-ruby-2.3.8.drv:{out}
• The input named `ruby-2.3.8` differs
  - /nix/store/n6sbal9nmmnb6f9qg53n7lnskadv2p1l-ruby-2.3.8.drv:{out}
  + /nix/store/w22ldvcmfzkl0ms9r346ls95rk5l4w3b-ruby-2.3.8.drv:{out}
  • The set of input names do not match:
      - source
  • The environments do not match:
      patches=''
          ←/nix/store/swd1jahgs16x7vc13pqyha8h3v4ra5fb-source/patches/ruby/2.3/head/railsexpress/01-skip-broken-tests.patch /nix/store/swd1jahgs16x7vc13pqyha8h3v4ra5fb-source/patches/ruby/2.3/head/railsexpress/02-improve-gc-stats.patch /nix/store/swd1jahgs16x7vc13pqyha8h3v4ra5fb-source/patches/ruby/2.3/head/railsexpress/03-display-more-detailed-stack-trace.patch←
      ''
```

Please advise, I've no idea. :)
