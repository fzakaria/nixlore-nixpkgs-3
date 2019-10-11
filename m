From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: Set THELOUNGE_HOME environment variable
Date: Fri, 11 Oct 2019 19:21:20 +0000
Message-ID: <70318.c541192059@nixpkgs.nixlore.dev>
In-Reply-To: <70318@nixpkgs.nixlore.dev>
References: <70318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70318#issuecomment-541192059
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wouldn't suggest to set this environment variable globally.

Instead, we might want to patch the CLI to use the used state directory location as a default. Reading its [function definition](https://github.com/thelounge/thelounge/blob/9ef5c6c67e463c1f401e33b21dfb5641636e5ed1/src/command-line/utils.js#L56), this could be accomplished by adding a
```
echo /var/lib/thelounge > $out/lib/node_modules/thelounge/.thelounge_home
```

to the `thelounge` `postInstall` in `pkgs/development/node-packages/default-v10.nix`.
