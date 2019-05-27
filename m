From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Mon, 27 May 2019 20:44:34 +0000
Message-ID: <61981.c496302534@nixpkgs.nixlore.dev>
In-Reply-To: <61981@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#issuecomment-496302534
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the problem with setting `LD_LIBRARY_PATH` for drivers that don't need it?

Unnecessary overhead looking for libraries in those folders (on 64-bit systems, this may involve actually finding the library and then figuring out it's not for the right architecture). Potential to result in overriding libraries that were not intended to be. And generally we shouldn't be setting environment variables that are not needed.
