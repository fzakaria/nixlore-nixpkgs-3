From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insecure nokogiri and sanitize gem versions
Date: Tue, 02 Apr 2019 10:06:10 +0000
Message-ID: <58709.c478930600@nixpkgs.nixlore.dev>
In-Reply-To: <58709@nixpkgs.nixlore.dev>
References: <58709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58709#issuecomment-478930600
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's embarrassing, I also forgot to subscribe to updates for `html-proofer` :o

I've just pushed the fixes for `html-proofer` and `gollum` to `master` (both are now using `nokogiri 1.10.2`) and will backport them ASAP. Gollum is still using `sanitize 2.1.1` but that version should be fine ("LTS" branch - https://github.com/rgrove/sanitize/releases - but I should double-check that).

**Update**: Backported to `19.03` (https://github.com/NixOS/nixpkgs/pull/58767) and `18.09` (https://github.com/NixOS/nixpkgs/pull/58770).
