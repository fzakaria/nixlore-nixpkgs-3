From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Thu, 02 Jan 2020 08:17:32 +0000
Message-ID: <75031.r337555356@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#pullrequestreview-337555356
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a documentation improvement (see review comment) and a question/idea.
I was thinking about the difference between `options.x = submoduleWith { modules }` and `config.x = modules`.
Did you or @danbst try hiding option docs by adding them through a `config` definition instead of the `modules` parameter?
I haven't checked this, but assuming you can use option priority (`mkForce` etc) to override the set of `config` modules, that may be a reason to pick the one or the other.

Perhaps these questions can also be addressed in the documentation.
