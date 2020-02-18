From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 5.0.45 -> 5.0.74
Date: Tue, 18 Feb 2020 05:53:17 +0000
Message-ID: <80404.r360084396@nixpkgs.nixlore.dev>
In-Reply-To: <80404@nixpkgs.nixlore.dev>
References: <80404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80404#pullrequestreview-360084396
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
executables appear to work

```
[101 built, 93 copied (74.8 MiB), 14.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80404
1 package built:
metasploit
```

still get some noise though, but this is probably a ruby/metasploit behavoir:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-80404]$ ./results/metasploit/bin/msfconsole --help
Following files may not be writable, so sudo is needed:
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/bin
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/bin
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/nokogiri-1.10.8.info
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/pg-0.21.0.info
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/sqlite3-1.4.2.info
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/bundler
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/cache
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/doc
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/extensions
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/gems
  /nix/store/c6ak37kddbivr8y3d321c5jmmcvayl8s-metasploit-bundler-env/lib/ruby/gems/2.6.0/specifications
Usage: msfconsole [options]
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
