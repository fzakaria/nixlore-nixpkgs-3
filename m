From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add ruby bundler support
Date: Wed, 21 Aug 2013 10:37:52 +0000
Message-ID: <852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/852
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have an option to generate nix packages from ruby bundler like packages and add relevant support in nixpkgs. I want to make some nixos modules for packages which use bundler.

I would like to implement this. I know @MarcWeber was working on this, but i don't know what is the state of his work.

What do you think is the best approach here? There are two ways I can think of, which all involves first parsing of Gemfile.lock and then:
- Use gem nix to add dependencies, but this would mess up generated ruby packages with speciffic version of pacakges, which is not nice.
- Generate dependecies using gem nix in some other file and somehow include them in generated nix expression.
- Add bundler support in gem nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/852
