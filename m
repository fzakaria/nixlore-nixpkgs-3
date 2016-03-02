From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 2.4.8 -> 2.5.2
Date: Wed, 02 Mar 2016 15:21:38 +0000
Message-ID: <13468.c191285344@nixpkgs.nixlore.dev>
In-Reply-To: <13468@nixpkgs.nixlore.dev>
References: <13468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13468#issuecomment-191285344
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the rake call in gitlab:

```
/nix/store/h0bzdyrwwi23j121ma3ynb7p8rm54lbf-gitlab/lib/ruby/gems/2.2.3/bin/rake: line 9: require: command not found
/nix/store/h0bzdyrwwi23j121ma3ynb7p8rm54lbf-gitlab/lib/ruby/gems/2.2.3/bin/rake: line 11: version: command not found
/nix/store/h0bzdyrwwi23j121ma3ynb7p8rm54lbf-gitlab/lib/ruby/gems/2.2.3/bin/rake: line 15: syntax error near unexpected token `('
/nix/store/h0bzdyrwwi23j121ma3ynb7p8rm54lbf-gitlab/lib/ruby/gems/2.2.3/bin/rake: line 15: `  str = str.dup.force_encoding("BINARY") if str.respond_to? :force_encoding'
```

I'd like to revert this? Or do you know a fix?
