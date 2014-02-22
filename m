From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Append extraConfig to the generated config
Date: Sat, 22 Feb 2014 15:18:32 +0000
Message-ID: <1610.c35804957@nixpkgs.nixlore.dev>
In-Reply-To: <1610@nixpkgs.nixlore.dev>
References: <1610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1610#issuecomment-35804957
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkOrder was something that I added for some rewrite of NixOS which never merged into the trunk (at the time).  The idea is similar to mkOverride, except that you do not define which priority you want, but which position you want.  The merge logic will then sort all the properties based on this order before removing the property and giving it to the merge function.

It used to be implemented but had no usage in the master branch of NixOS, so it got removed during the last rewrite of the module system.
