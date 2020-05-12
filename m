From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Tue, 12 May 2020 01:30:59 +0000
Message-ID: <84377.c627054691@nixpkgs.nixlore.dev>
In-Reply-To: <84377@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#issuecomment-627054691
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran thanks for your feedback. I've finally come back around to this PR. While still heavily WIP I'm making some progress and can somewhat address your points now.

1. I understand. Fortunately NixOS makes it trivial to pin modules so you can take as long as you need to migrate. See https://nixos.org/nixos/manual/#sec-replace-modules for details if you aren't already familiar with this.
2. `tomcat` is established and stable enough that dramatic changes aren't frequent. `diff` is a pretty solid tool for maintainers to guard against the type of problems you mention. Building `server.xml` the way this new module does is much more flexible and just as robust as the use of `sed` (which is scary! :scream:) in the current module.
3. That could be useful, though not strictly required. Something to keep in mind.
4. I'm glad you mention the logs here. I hadn't added this option into my rewrite yet, but definitely should have. I have now added a `logDir` option which will store `tomcat` access logs. I'm still looking into the implications of the `work` directory. The way the current module copies configuration into stateful directories is **bad**. The new module has separated configuration from stateful data so configuration can be truly immutable, which is not only much cleaner, but a big win.

5. You are definitely correct - this shouldn't be forced upon users who don't want/need it. I have fixed this now. The idea is that if you are using `tomcat` as an actual web server (as opposed to pairing with `nginx`/`httpd`) you want to pull in `tomcat-native`, otherwise you don't.

6. `catalinaOpts` and `javaOpts` have been added back in :+1:. Upstream suggests **NOT** using `sharedLibs` and `commonLibs` to a point where they have removed the way this worked in `tomcat` versions `6` or `7`. Upstream suggests including `jar` files in your web application, which seems to fit the nix way of doing things reproducibly (build your apps with `maven`/`gradle` and specify all dependencies exactly). There is still the ability to do this (and I'll document it, it is relatively elegant) using `catalina.properties` but I don't think as a distro we want to promote things upstream is suggesting users steer clear of.

More to come.
