From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrading environment, `gist` command fails
Date: Mon, 22 Feb 2016 19:09:51 +0000
Message-ID: <13374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13374
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `nix-env -u --always` to update my environment, the `gist` command fails. I suspect this is due to a dependency that is failing to be capured in a build product, since the error seems to suggest a ru by module required by gist disappeared.
```
[maurer@fragarach:~]$ gist
/nix/store/ffa9fzypzwxw8gggwsgw60c1wmymh1ar-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
    from /nix/store/ffa9fzypzwxw8gggwsgw60c1wmymh1ar-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
    from /home/maurer/.nix-profile/bin/gist:16:in `<main>'

[maurer@fragarach:~]$ which gist
/home/maurer/.nix-profile/bin/gist
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13374
