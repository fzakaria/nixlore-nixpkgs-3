From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Tue, 02 Sep 2014 21:18:38 +0000
Message-ID: <3833.c54219271@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-54219271
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: the second commit has to change the hashes.  This is because previously coreutils was not tested (because of a similar oversight) and the second commit also fixes that.  I can take the second commit to two parts:
- one documenting explicitly what's happening to perl (which can incorporate your assert that I pretty much like) => this will not change the hashes,
- one that changes the buggy coreutils behavior (this has to change the hashes, because it's a behavior change).

Just wait with this for the staging merge this week and I'll implement your assert in the meantime and force push to here.
