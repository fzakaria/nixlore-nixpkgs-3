From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Thu, 05 Jul 2018 11:22:03 +0000
Message-ID: <30975.c402691094@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#issuecomment-402691094
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's exactly the use-case that I had in mind. Imagine you have a monorepo with multiple services, each in their own folder with their own default.nix that you can nix-shell and nix-build. On the top-level you can then add a shell.nix with, `mkShell { inputsFrom = [ serviceA serviceB ];` to pull all the dependencies together.

shellHooks are a bit more tricky because they also tend to assume things about `$PWD`. For example if you have a node package it might add `$PWD/node_modules/.bin` to the PATH. But that only works if you start the shell within the frontend service for example.
