From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 10 Apr 2020 12:28:06 +0000
Message-ID: <61923.c612007986@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-612007986
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I appreciate you giving it some thought, and I feel uneasy about occupying attention of several people with this subject.

> To be fair NixOS gives you the tool to create your own system user git but doesn't create it for you in this module ...

What do you mean here? Is there a way to create the user `git` in addition to `gitea`, and having it work with gitea's repositories and SSH keys?

> After spending some more time understanding your position and goals I wonder if this solution is adequate for you: ...

It doesn't seem good. It's non-modular (it "appropriates" the `services.postgresql.initialScript` option and thus kind of violates encapsulation, and it's impossible to use several scripts like this), and I'll need to write code that would generate this file. Also, this solution is too "hacky" and would leave too much noise in the configuration files.

So I'll probably end up writing a generic module that would generate systemd service(s) to (1) generate a random password file or copy it from somewhere, (2) create a postgres user and assign the password to it, (3) make this file accessible to a specified user.
