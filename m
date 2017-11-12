From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutable user eval test
Date: Sun, 12 Nov 2017 20:57:04 +0000
Message-ID: <31034.c343767027@nixpkgs.nixlore.dev>
In-Reply-To: <31034@nixpkgs.nixlore.dev>
References: <31034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31034#issuecomment-343767027
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this PR performs tests purely based on the state of configuration, without access to actual disk. This means it won't be able to work accurately for #4990 in a corner case if a `users.extraUsers.<name>.passwordFile` is pointing to a path which has a symlink in it. I think it means that a VM-based test for #4990 will still bring some value.
