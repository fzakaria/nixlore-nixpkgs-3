From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Fri, 13 Jun 2014 05:36:07 +0000
Message-ID: <2821.c45977434@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45977434
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 "chown the proper entries" can be a somewhat expensive operation, if you have sizeable SAN attached or so. Just an ordinary /nix/store can get quite unwieldly. Not to mention filesystems that happens to be offline during activation.

I don't understand the desperate need to not specify uids in the configuration. As long as we deal with filesystems that handles file permissions by means of mutation, we need a way to map our configs to that reality. Now, if you would give me a fs with declarative permissions, things would look considerably better.

I admit that the way NixOS specifies uids/gids for different services is unsustainable. I think that responsibility should be moved out of NixOS and put on the user instead. I'm not sure how to do that in a convenient way though.

Another possibility could be to run all services as root, but properly isolated in containers that specify what state they are allowed to modify.
