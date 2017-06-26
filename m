From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why isn't Intellij community edition build from source?
Date: Mon, 26 Jun 2017 18:04:23 +0000
Message-ID: <26866.c311136254@nixpkgs.nixlore.dev>
In-Reply-To: <26866@nixpkgs.nixlore.dev>
References: <26866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26866#issuecomment-311136254
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be nice to make a Project (that tab next to Pull Requests) for "big gnarly binary packages that we'd like to build from source" so we can track things like this, Electron, bazel, openjdk for mac, and a few others. Then motivated folks could go browse them and figure out how to turn them into source builds.

I wouldn't say that bootstraps are fundamentally bad but they do make builds more annoying. The OpenJDK build for Linux currently has a bootstrap expression for building a bootstrap compiler that then gets fetched to build the one we actually use. It's a fairly common pattern and not an awful one (unless you want source builds because you're afraid of Ken Thompson attacking you; then you're probably out of luck)
