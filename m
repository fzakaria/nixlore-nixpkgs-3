From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing-gtk: explicitly depend on gobjectIntrospection
Date: Fri, 26 Jan 2018 05:51:58 +0000
Message-ID: <34277.c360690891@nixpkgs.nixlore.dev>
In-Reply-To: <34277@nixpkgs.nixlore.dev>
References: <34277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34277#issuecomment-360690891
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wouldn't have found `enableIntrospection` if it didn't break after I'd just added the `gobjectIntrospection` dep to `syncthing-gtk` itself.

I've taken out `withGTK = true`, and `syncthing-gtk` did build and run fine. But it's not clear to me why that's redundant with `enableIntrospection` turned on; it seems that `gtk3` is added to `propagatedBuildInputs` if `withGTK` is true, and isn't if `withGTK` is false even if `gtk3` still ends up being a transitive `buildInput` via `gobjectIntrospection`. Would it be possible for `gtk3` not being propagated to make a difference?
