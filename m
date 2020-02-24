From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: gitaly throws warnings at the user
Date: Mon, 24 Feb 2020 22:10:01 +0000
Message-ID: <79374.c590574339@nixpkgs.nixlore.dev>
In-Reply-To: <79374@nixpkgs.nixlore.dev>
References: <79374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79374#issuecomment-590574339
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing this same warning message with nixpkgs pinned to 71be729a58e8e4acdc173a2e7b263402eaa9b117.  It looks like the json ruby gem is getting loaded from two separate paths.  One path is just a symlink to the other.

```
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/m36nfridl57qzzz5jsjrb1d5lxww5255-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/5h4i43yk9nakdf4wn2j4yp79sfm2f8gg-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
```
