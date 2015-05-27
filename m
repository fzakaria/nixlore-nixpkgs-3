From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitolite-shell: No such file or directory
Date: Wed, 27 May 2015 19:34:21 +0000
Message-ID: <8020.c106046996@nixpkgs.nixlore.dev>
In-Reply-To: <8020@nixpkgs.nixlore.dev>
References: <8020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8020#issuecomment-106046996
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing that gitolite writes some nix store paths somewhere, and then things break when the nix garbage collector removes those paths. Hack: search for the missing path (inside gitolite config files or whatnot) and possibly update it to a working path.
