From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Thu, 05 Jul 2018 01:59:40 +0000
Message-ID: <30975.c402585224@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#issuecomment-402585224
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `inputsFrom` is so intriguing.

I'm wondering if one major usecase is say you have multiple projects each with their own `shell.nix`, and you could create 1 master `shell.nix` that merges all subproject's `shell.nix` in case you wanted to work on all the subprojects together.

@zimbatm Could you enumerate what other usecases you envision for `inputsFrom`?

Also with regards to merging shell hook, this is definitely something that would be cool as well as long as the shell hooks were written in a way that didn't conflict with each other. My project's shell hook tends to be creating relevant environment variables. So they could be automerged. However I'd imagine in some cases you wouldn't want to auto merge them. Maybe some function that can explicitly compose the shell hooks based on the `inputsFrom`.
