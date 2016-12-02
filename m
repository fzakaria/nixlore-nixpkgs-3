From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Fri, 02 Dec 2016 01:48:40 +0000
Message-ID: <20836.c264351290@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-264351290
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents:

When it comes to a production environment, I have adopted the solution to run the latest stable release and those expressions not available (or not updated) in the release, I include separately from master. I tend to copy the expression into my config folder and then import into `configuration.nix`.
I do the same with expressions that are not available (i.e. the Sublime Text 3 Dev builds, which are only available for licensed users).

I understand the level of distrust in certain packages due to the rather cumbersome task of keeping track of what is being updated. However, there is a reason, the channel is called `nixos-unstable` :)
I have actually found the velocity of the project to be rather refreshing, since I tend to use the "latest and greatest" software to build solutions.

At the same time, the investments @grahamc and others have made into the vulnerability roundups and the efforts to use NixOS in commercial environments in more and more places do require a certain level of review. I am just starting to wonder if there should be some sort of solution purely for the stable releases. At the same time, not very many committers actually commit into the releases.
Personally, I have started signing all my commits and I generally only touch packages I understand. In terms of PRs, I build every single one before merging in. But when it comes to security, there is only so much you can do. Nobody has the time to spend hours on each PR to run a small security review.

I am interested to see what various people have to say about this. It would be sad to see people discouraged from contributing in any way. I think that should be in everybody's mind going forward. We did not show up in GitHub's list of projects with the most contributors without reason. We have made it comparably easy to contribute and have given those who have proven competence the ability to help others.
