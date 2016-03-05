From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sat, 05 Mar 2016 09:45:34 +0000
Message-ID: <13667.c192614132@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192614132
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, the manual is misleading! We should definitely fix that, sorry for confusion.

What `propagatedBuildInputs` does is it adds listed dependencies to a file in `nix-support` directory. When later this package is listed in `buildInputs` somewhere, `stdenv` checks if there is anything in that file, and adds all packages listed there as implicit additional `buildInputs`.

On the other hand, there you need to specify to GStreamer how can it find its plugins -- usually it can be done via an environment variable, which you can "specify" for package via `makeWrapper` which sets it before running. Other example where `wrapProgram` can be useful is when your application tries to call some binary via `exec` -- so you need to add it to `PATH`.
