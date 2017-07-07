From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: hide warnings when setting PATH
Date: Fri, 07 Jul 2017 22:19:27 +0000
Message-ID: <27227.c313806318@nixpkgs.nixlore.dev>
In-Reply-To: <27227@nixpkgs.nixlore.dev>
References: <27227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27227#issuecomment-313806318
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any other conditions under which fish `set` can output to stderr? I just want to make sure we don't end up suppressing other errors which we might actually care about. If there could be, we should actually check and only redirect stderr when we know the directories we're adding to the path don't currently exist. If not, I think this should be fine.
