From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepass: improvements
Date: Mon, 24 Aug 2015 16:50:23 +0000
Message-ID: <9249.c134297283@nixpkgs.nixlore.dev>
In-Reply-To: <9249@nixpkgs.nixlore.dev>
References: <9249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9249#issuecomment-134297283
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz : I saw an earlier commit named: "Lay down the foundation for packaging the .NET echosystem" for which you seem the author and for which I had a failed merge to solve (which is
done in this version). When I first saw this commit, I thought that it may have automated this
icon extraction problem which I noticed after testing it didn't. 

Now that we compile from sources
instead of deploying binaries, there should always be an application icon in the source package
which we could exploit for conversion to free desktop png. The minimal requirements assuming
the `*.ico` contain only the application's icons (which it should) would be that the user provide
its **location** and the **name** of the target icons (without extension).

Adding this feature would provide us with an almost automated freedesktop icon compliance
for mono packages which I my view would be great for desktops users. What do you
think? 

I'm no mono developer so I'm unsure whether mono packages always resort to
`*.ico` ressource for their icons. Anyone could confirm/infirm this?
