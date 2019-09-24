From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Tue, 24 Sep 2019 19:04:43 +0000
Message-ID: <69318.c534703516@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534703516
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest - the situations about `EDITOR = "nano"` bothers me, seems like I also encountered that.

If `EDITOR = [ ]` =>
https://github.com/NixOS/nix/blob/84de8210040580ce7189332b43038d52c56a9689/doc/manual/command-ref/nix-env.xml#L337-L344

The `nano` in the whole code base, relevant to our context, coincide with presence of case insensitive match `editor` only in:
https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/nixos/modules/programs/environment.nix#L19-L26

while

https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/lib/modules.nix#L519

So by default `priority` is `0`, `mkDefault` sets `priority` from default to to `1000`.

Also, suddenly appears Deus ex machina:
https://github.com/NixOS/nixpkgs/blob/a7bf8161fa834a602278c15fcbdd955656b3aed8/lib/modules.nix#L535-L536

Changing the default priority from `0` to `100` everywhere.

So `EDITOR = [ ]` with priority `100`, and the lower the values - the higher the priority, so it must win over `mkDefault "nano"` in any case, so it is very weird. Maybe we were both running on the release that still has `nano` as a default or else - it may be some dirty hacks inside `Nix` that restore defaults if they not set, but since `EDITOR = [ ]` erases what ever was there before & since I would not go also reading Nix C++ code hacks for this minor fix. In both cases it is better to be right by the Nix language/repo rules, and be implicitly declarative in the Nix code. And I set myself the the `.` right here.

Seems like I gathered enough facts to be sure that this fix is the right thing to do.
