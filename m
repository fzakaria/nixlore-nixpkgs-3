From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 15:16:10 +0000
Message-ID: <36881.c372701648@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372701648
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc, let me remind you that I have no intention of offending you (or anyone else).

Firstly, even if you do not mean it, you do push NixOS in some general policy and direction with every PR that makes some non-leaf changes you merge.
Were not #35292 and #35355 trying to set a general policy and direction? Did they go through an RFC process?

#35355 got merged while the whole PA thing was on a salty wave, then the `stateVersion` part of it was completely reverted, and the end result is that all NixOS users now simply have non-persistent ALSA settings by default. All of that to save users from installing 2 Megs of tools most of them would install anyway? Shouldn't that have gone through an RFC process too?

Secondly, I see no reason to even have Nixpkgs RFCs, Nixpkgs is not a programming language or networking protocol. Nixpkgs has documentation and git-log where you can document decisions. Those sources should be the primary sources. It's a software project, not a "blueprint" type of project. What is left of RFCs (those that produce interest and get eyes, that is) consists of comments, the actual text of an RFC doesn't matter that much because it's not the actual implementation. You can get the same process on top of normal NixOS PRs/issues/ML by asking people to stay on topic.

I do agree that RFCs have their use. "Do your research first" policy is a good policy and RFCs can be a good way to force people adhere to it. Another, IMHO simpler and better way to archive the same is to force people to provide references for their NixOS PRs and forcefully close PRs that don't have enough research.

Thirdly, I'd like to hear technical arguments against this. "Please make an RFC" sounds like "let's stall this forever" to me. Sorry. Unless you revert all of #35355 and make an RFC for the direction it was pushing in, I don't think that's fair. Sorry.

Btw, vanilla `libpulseaudio` (if you ignore all unique deps it carries into closure with it) libs are almost exactly the same size as all ALSA tools combined. Meanwhile, `libcardiacarrest` is 84K. Just sayin~
