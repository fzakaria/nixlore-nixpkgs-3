From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Wed, 15 May 2019 17:33:02 +0000
Message-ID: <61312.c492749775@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-492749775
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Service is inlined (assertion also, but remaining stuff is so involved, so it's probably better comprehendable as separate declaration).
* I also realized that the service should be created even if no `autoTime` is set as it would be useful to permit starting the service manually.
* I hardcoded `tsm-client` as directory in `/etc` and `/var/lib` everywhere now.  I have to add that I made up this name; there is no "official" name for these directories provided by IBM (at least none that I heard of).
* Regarding `DSM_LOG`, this variable tells the software where to write logfiles to.  It must point to a directory where the invoking user has write access.  The way it is declared in the wrapper allows the user to override it at will.  However, if the user doesn't touch it, the wrapper lets it point to the user's HOME directory, as that is the only directory where it is very likely the invoking user has write access to.  I wanted to use `--set-default` to implement the override effect, but `makeWrapper` uses single quotes to enclose the argument in the resulting wrapper script which prevents `$HOME` from being resolved.  Therefore I implemented a command that's similar to `--set-default` but actually uses the *value* of `$HOME` here.
* The construct `''${` is needed to escape the string `${` as nix would try to resolve it as an antiquotation.  Prefixing with two single quotes is actually the recommended way (given in the Nix manual) to escape the `${` construct.
* Regarding the directories `/var/lib/tsm-client/*`: The client needs a directory where it stores the password it uses to connect to the server; that directory is declared in the configuration file (in `/etc/tsm-client/cli.dsm.sys`).  The client also needs a directory where it stores certificates received from the server on the first connection (and more files that I cannot explain); it stores those files somewhere in `$HOME`.  As all those files are created at some point, then must be kept around for future invocations, I considered them to be state and I put them in `/var/lib/tsm-client`.  I have to add that my statements above derive in parts from the documentation of IBM, in parts from personal experience of tsm's behaviour I couldn't find documentation for.
* Thanks, @flokli, for all the efforts you invest in my pull requests.  I really appreciate that!
