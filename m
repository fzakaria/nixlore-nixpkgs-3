From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount nfs shares as user in dolphin using KDE
Date: Tue, 18 Apr 2017 15:19:16 +0000
Message-ID: <24913.c294878849@nixpkgs.nixlore.dev>
In-Reply-To: <24913@nixpkgs.nixlore.dev>
References: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-294878849
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And a few minutes of research turned up #9848.  My summary of that discussion is that setuid programs are a Bad Idea in general, and there's a more modern approach to handing user mounts (udisks) that handles things better.

Some quick googling also suggests that dolphin should support udisks; there might be some configuration Nix should be doing to enable that.  I don't know if I'll have time to look into that in the next few days.
