From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Thu, 18 Apr 2019 10:34:41 +0000
Message-ID: <59344.c484445384@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-484445384
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joepie91 
To address your points in some order:

2 )
The application managed plugins problem is something that has bothered me for a while and I'm not sure what to do about it. 

My knee-jerk reaction is that applications need to support application-external plugin/setting management if we don't want strange things to happen? The reason I mention settings management, is because that's usually how plugins get added to the "current set of running plugins", right? My mental model is currently based off of firefox - for which I'm not sure of the details (but there's this mess of notes https://github.com/rycee/home-manager/issues/606 ) - which is to say, I think (?) I'm agreeing with you.

1 )
I don't see yet why game mods are special? I'm imagining that specific installation functionality would be handled by domain specific handlers anyway. Application specific hooks.

3 )
I will talk to you about this on IRC and update this post.

@eighal yeah I'm inclined to think so. My current heuristic for "plugins" is whether there is some central thing that needs to have plugins fed back into it, that being the interpreter/'s package environment.
But maybe I'm going about this from the wrong direction. Instead of thinking about plugins, maybe we should be thinking about "things that have a domain specific set of 'sub'packages, that must be fed-back the packages"? I wouldn't be surprised if this basically reduces to the thing going on with the fixpoint stuff.

Misc:
added ruby and jekyll to tentative list.

Edit:
Just a subpackageset is easy to make, it gets hairy with this fixpoint stuff which is needed for overrides.
