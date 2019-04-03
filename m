From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: cfg.configFile should be owned by cfg.user/cfg.group
Date: Wed, 03 Apr 2019 10:30:55 +0000
Message-ID: <58916.c479432850@nixpkgs.nixlore.dev>
In-Reply-To: <58916@nixpkgs.nixlore.dev>
References: <58916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58916#issuecomment-479432850
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, further tests also reveal that the `dataDir` needs to be owned by the user/group as well.  
I'd worked around this by setting that user's `home` to match.  

I'll look at implementing a fix as part of this PR, as they're both closely coupled.
