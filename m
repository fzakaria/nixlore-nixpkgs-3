From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed: very ancient version of nwjs
Date: Mon, 19 Mar 2018 14:38:02 +0000
Message-ID: <37361.c374234623@nixpkgs.nixlore.dev>
In-Reply-To: <37361@nixpkgs.nixlore.dev>
References: <37361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37361#issuecomment-374234623
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d be in favor of a drop; people will complain if they still use it, if that happens we can restore & update, or the package is pulled outside of nixpkgs until someone can push and maintain a recent update.

In fact I agree with you, I've observed this "restore & update" pattern with some bigger applications (especially web-services) and I think that this is unneeded extra-work for the nixpkgs maintainers and release managers before each release.

Before I file a patch to either {drop it,mark it as broken} or fix the dependency issue, I'd like to check two things before:

- is there any active fork? I'd like to ensure that the project is actually dead/unresponsive or does it have a working/maintained fork?
- check in the IRC if there are active `zed` users (I don't use it, I just fixed the derivation to help @svanderburg to get rid of `npm2nix`). If there are any, we should ask them to take over maintenance (or ask them to create their own overlay)

I'll try to have a deeper look into it tonight, when I know more and have an actual opinion on how to proceed, I'll leave a comment here.
