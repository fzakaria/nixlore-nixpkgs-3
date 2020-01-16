From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 12.6.2 -> 12.6.4
Date: Thu, 16 Jan 2020 15:07:53 +0000
Message-ID: <77645.c575194433@nixpkgs.nixlore.dev>
In-Reply-To: <77645@nixpkgs.nixlore.dev>
References: <77645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77645#issuecomment-575194433
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for replying so late - most things seem okay from my testing, but this suffers from the same issue as 12.6.3 (and possibly 12.6.2?) - when pushing to a repo you get warning messages about the `json` module being loaded multiple times:

```
remote: /nix/store/0wn3i5si4mmszzj09ciz6kvnkgh9qdwa-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/py65868jzwx2bxdfh27c1byjkxy4x62b-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/0wn3i5si4mmszzj09ciz6kvnkgh9qdwa-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/py65868jzwx2bxdfh27c1byjkxy4x62b-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/0wn3i5si4mmszzj09ciz6kvnkgh9qdwa-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/py65868jzwx2bxdfh27c1byjkxy4x62b-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/0wn3i5si4mmszzj09ciz6kvnkgh9qdwa-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/py65868jzwx2bxdfh27c1byjkxy4x62b-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
```

While this is probably not serious, it looks bad and will probably be confusing to end users. I've tried debugging this and have found where in the gitaly code it's triggered (in `gitlab_logger.rb`), but not why.
