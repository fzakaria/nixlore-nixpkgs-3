From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide better defaults for packages with plugins or useful hints
Date: Mon, 24 Mar 2014 16:49:18 +0000
Message-ID: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #1756, some packages are kind of downgrading now.
I'll be talking about Firefox as that's what actually hit me, not sure about other packages.

I believe that `firefox-with-plugins` should be the default one. We can call them `firefox` and `firefox-vanilla` or something like this. That's what most of the users expect, I'm sure.

Alternatively, we can make nix-env _suggest_ other versions of this same package interactively. E.g. if I do `nix-env -i firefox` it asks me whether I want `firefox` or `firefox-with-plugins`, and those, who know what they want can use `-A`.
I'm not sure how to properly implement this, as matching by a prefix is definitely a bad idea. Maybe add an attribute to package expressions called `suggested` or `seeAlso` and if you `nix-env -i` a package with such an attribute you get a list of suggestions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2021
