From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complaints of name collisions when building openjdk
Date: Tue, 18 Oct 2016 09:00:57 +0000
Message-ID: <15253.c254448664@nixpkgs.nixlore.dev>
In-Reply-To: <15253@nixpkgs.nixlore.dev>
References: <15253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15253#issuecomment-254448664
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The collision for `bin/java` still occurs between `openjdk` and `openjdk-jre` in branch release-16.09.

This leads to a catch 22. `nix-env --set-flag priority openjdk 10` can only be called after openjdk has installed, but it will not install while the collision has not been resolved.

The files that cause the collision are exactly the same.
