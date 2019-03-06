From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Wed, 06 Mar 2019 10:44:35 +0000
Message-ID: <56943.c470059976@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-470059976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is another issue caused `strictDeps` being enabled for Python packages (https://github.com/NixOS/nixpkgs/pull/54182); I also noticed it in https://github.com/NixOS/nixpkgs/pull/56783#discussion_r261937090.

`strictDeps` probably prevents the setup hook in `nativeBuildInputs` from running; though, I would expect `hostOffset` to work:

https://github.com/NixOS/nixpkgs/blob/51174e7b7b464519f65cd878c0c668b4325fb2d1/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L13

We will need to fix the setup hook? cc @Ericson2314 @hedning
