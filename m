From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 23 Jul 2017 01:23:14 +0000
Message-ID: <27006.c317221754@nixpkgs.nixlore.dev>
In-Reply-To: <27006@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#issuecomment-317221754
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I separated the package into two versions so it doesn't require 32-bit versions of everything. One thing I changed is the inclusion of protocols. If `includeGUI && includeProtocols`, then they are included twice, but I don't think it's worth symlinking it (it's only 1MB).

Since some things changed, I'd love the other reviewers to have another look (especially the `buildEnv` part)
