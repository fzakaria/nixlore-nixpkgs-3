From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: Configurable download directory permissions
Date: Mon, 07 Oct 2019 01:52:20 +0000
Message-ID: <70542.c538813805@nixpkgs.nixlore.dev>
In-Reply-To: <70542@nixpkgs.nixlore.dev>
References: <70542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70542#issuecomment-538813805
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this probably merits some discussion.

I had a similar problem as you. In my case I wanted to make sure that both the `download-dir` and `incomplete-dir` were readable by others over NFS. However, when I was looking into this I have also locally modified the `transmission` service to set the `homeDir` and `settingsDir` permissions to `700` (not readable by the transmission group nor by others), as I didn't see a need for anything more permissive. The latter works perfectly fine for me.

If there's a need for different permissions on different machines, perhaps they should be configurable?
I'd be happy to get rid of my local modifications.
