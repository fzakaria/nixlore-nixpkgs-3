From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Thu, 16 Feb 2017 00:03:27 +0000
Message-ID: <22764.c280183600@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-280183600
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
> The path of the current machine's Nixpkgs tree is available via `config.nixpkgs.path` IIRC.

No, this is not an option, because this code solve the closure of the modules considered for the module system.  So `config.[...]` is doomed to do an infinite recursion.  This can only leave as a special attribute of the module system, and cannot be influenced by any mean by the evaluation of the configuration, like the imports.
