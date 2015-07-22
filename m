From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: update logstash to 1.5
Date: Wed, 22 Jul 2015 00:52:14 +0000
Message-ID: <8936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8936
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates logstash, and fixes the logstash test.

Unfortunately, this doesn't (yet) support plugins. Logstash now uses Bundler, and so their old way of allowing you to specify a path to directory full of plugins (by modifying `$GEM_PATH`) no longer works. They provide a `bin/plugin install` mechanism to modify their Gemfile (which, remember, is arbitrary Ruby code), and then drive Bundler to install the gem alongside logstash. Yeah. So that's not going to work for us.

I'll inevitably need to rewrite this to build logstash from source using the (as of yet unreleased) new Bundler builder.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8936
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
