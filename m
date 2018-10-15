From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport #46453
Date: Mon, 15 Oct 2018 01:42:37 +0000
Message-ID: <48155.c429683743@nixpkgs.nixlore.dev>
In-Reply-To: <48155@nixpkgs.nixlore.dev>
References: <48155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48155#issuecomment-429683743
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuelrivas Yea, the "chance it might break some workflows" was intended to fit within the "shouldn't" part of "shouldn't break any existing code." i.e. it is a slight change in mechanism, so it's hard to say for sure that nothing will break even though it seems unlikely that anything would break.

Basically, we've change `env` to be based on `shellFor`. `shellFor` is designed to do much the same job as `env` was originally, except to get the inputs of multiple packages instead of just one. So it's possible that in the generalization from one to many we failed to port some behavior or something along those lines. It looks to me like `shellFor` should cover everything correctly, but the fact that it's a new and different system gives me pause for backporting to a stable channel.

My preference would be to do the backport:

- This change is largely an implementation detail, so it's the kind of change that can be easily reverted if it turns out to be a bad change to shove on a stable channel.
- It's a change that I feel fairly confident is a stable change.
- EDIT: The change also improves some workflows. The old `env` did some things a little wrong that `shellFor` does right. So assuming I'm right that there's nothing in the inverse of that, this should be an improvement.
