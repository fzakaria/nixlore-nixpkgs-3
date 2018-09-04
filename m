From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Tue, 04 Sep 2018 14:19:35 +0000
Message-ID: <42537.c418384629@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-418384629
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I just changed. I'm building the test VM now. 

I'm also adding an if-then block so that the directories are created only if they don't already exist. That way if users have other permissions, or decide to change them after the fact, the script will leave them alone.
