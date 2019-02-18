From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.overcommit: init at 0.46.0
Date: Mon, 18 Feb 2019 16:37:14 +0000
Message-ID: <54263.c464802786@nixpkgs.nixlore.dev>
In-Reply-To: <54263@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263#issuecomment-464802786
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not work for me..

1. I checked out the branch.
2. Executed `nix run -f . gitAndTools.overcommit mdl ruby`.
3. Created minimal config:
```yml
verify_signatures: false

PreCommit:
  Mdl:
    enabled: true
```
4. Executed `overcommit --install`
5. Staged a change in a Markdown file.
6. Then tried to commit, resulting in this:
```
This repository contains hooks installed by Overcommit, but the `overcommit` gem is not installed.
Install it with `gem install overcommit`.
```

Furthermore, if I understand your changes correctly, the hooks aren't wrapped:
```
$> head -n20 .git/hooks/pre-commit
#!/nix/store/k6bmp8wix8f350nwkrmcybx3b7yfbcam-ruby-2.5.3/bin/ruby

# Entrypoint for Overcommit hook integration. Installing Overcommit will result
# in all of your git hooks being copied from this file, allowing the framework
# to manage your hooks for you.

# Prevent a Ruby stack trace from appearing when we interrupt the hook.
# Note that this will be overridden when Overcommit is loaded, since the
# InterruptHandler will redefine the trap at that time.
Signal.trap('INT') do
  puts 'Hook run interrupted'
  exit 130
end

# Allow hooks to be disabled via environment variable so git commands can be run
# in scripts without Overcommit running hooks
if ENV['OVERCOMMIT_DISABLE'].to_i != 0 || ENV['OVERCOMMIT_DISABLED'].to_i != 0
  exit
end
```
