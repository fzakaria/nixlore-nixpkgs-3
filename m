From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fame: init at 2.5.2
Date: Mon, 07 Aug 2017 21:41:43 +0000
Message-ID: <27145.c320788686@nixpkgs.nixlore.dev>
In-Reply-To: <27145@nixpkgs.nixlore.dev>
References: <27145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27145#issuecomment-320788686
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I've applied your changes, however running `$(nix-build --no-out-link -A gitAndTools.git-fame)/bin/git-fame` doesn't work; running `$(nix-build --no-out-link -A gitAndTools.git-fame)/lib/ruby/gems/2.3.0/gems/git_fame-2.5.2/bin/git-fame` does though
```
$ $(nix-build --no-out-link -A gitAndTools.git-fame)/bin/git-fame
/nix/store/3d7a11zliyy2djcphlq5mx6rr1yxlll3-bundler-1.14.6/lib/ruby/gems/2.3.0/gems/bundler-1.14.6/lib/bundler/rubygems_integration.rb:408:in `block in replace_bin_path': can't find executable git-fame (Gem::Exception)
        from /nix/store/3d7a11zliyy2djcphlq5mx6rr1yxlll3-bundler-1.14.6/lib/ruby/gems/2.3.0/gems/bundler-1.14.6/lib/bundler/rubygems_integration.rb:434:in `block in replace_bin_path'
        from /nix/store/86ahl0dm6j72f34rh191dafp8jhda9kp-git-fame-2.5.2/bin/git-fame:18:in `<main>'
```
