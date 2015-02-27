From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Fri, 27 Feb 2015 12:12:45 +0000
Message-ID: <6497.c76385745@nixpkgs.nixlore.dev>
In-Reply-To: <6497@nixpkgs.nixlore.dev>
References: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497#issuecomment-76385745
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, thanks!
I've been thinking about using a nixos option again, but I'm still not sure whether that is the better approach for where the parameter is being used.

I'm currently updating the nixos module for Xen, and in it I wanted to use the new parameter when calling eval-config.nix (https://gist.github.com/ts468/abf455baf8eaf8ed86c7, line 116). What do you think? Doesn't an additional parameter make sense there? To me it looks cleaner than passing an nixos option within extraConfig.
