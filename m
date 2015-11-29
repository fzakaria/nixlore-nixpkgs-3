From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable syncthing's update notification
Date: Sun, 29 Nov 2015 13:53:57 +0000
Message-ID: <8910.c160417632@nixpkgs.nixlore.dev>
In-Reply-To: <8910@nixpkgs.nixlore.dev>
References: <8910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8910#issuecomment-160417632
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment I think the update message is disabled - the current build process results in a release that thinks that it is not a real release and thus does not seem to update at all. At least I get this message (in the 0.12 branch).

I found that we could also set "buildFlags = [ "-tags noupgrade" ]" in the buildFromGithub function, but I haven't been able to prove that this actually does anything: the non-release version might be  superceding this setting.
