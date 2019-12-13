From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wordpress: no option to add languages
Date: Fri, 13 Dec 2019 11:32:34 +0000
Message-ID: <75598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


services.wordpress has no option to add different languages.

A simple option like services.wordpress.<name>.languages similiar to plugins or themes would suffice.
${concatMapStringsSep "\n" (language: "cp -r ${language} $out/share/wordpress/wp-content/languages/${language.name}") cfg.languages}
in line 37 of the service definition would solve this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75598
