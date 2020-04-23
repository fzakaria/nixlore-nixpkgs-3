From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Thu, 23 Apr 2020 22:08:29 +0000
Message-ID: <85836.c618697017@nixpkgs.nixlore.dev>
In-Reply-To: <85836@nixpkgs.nixlore.dev>
References: <85836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85836#issuecomment-618697017
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really a fan of the fact that installing `bat-extras` without any configuration will pull in `rustfmt`, `clang-tools`, etc.

It looks like the only one of these dependencies that's actually used during the build process is `shfmt`, and even that's just to minify the source (I'm not sure what the practical reason is to do this either).

My inclination is to say we should instead expose `bat-extras` as a collection of derivations, one for each script, so we can put the dependencies on each script separately. `prettybat` still needs config in this case, but that seems a lot more reasonable than making me pull in `rustfmt` and `clang-tools` simply because I wanted `batgrep`. Each of the nested derivations can wrap a central hidden bat-extras derivation that does the actual build, and the wrappers will then just run `wrapProgram` as necessary on the script they expose. This means installing multiple scripts will only build the core bat-extras once.

As for `shfmt`, I'm not sure how lightweight it is; should we just go ahead and allow `build.sh` to minify using it (since the default is to minify the library scripts) and therefore require it for any of the scripts, or should we disable minification in the build? I just tested, minifying library scripts reduces the resulting `bin` folder from 84KB to 52KB (and `--minify=all` takes that to 48KB). I also benchmarked `bash -n batgrep` (i.e. just parsing the script) and the unminified version is 3.1ms ± 0.4ms with the minified version being 2.6ms ± 0.4ms, so not much of a difference and hardly seems worth bothering. So I'm inclined to say we should `--minify=none` and avoid depending on `shfmt` for anything besides `prettybat`.
