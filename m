From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All options should have types
Date: Thu, 21 Jan 2021 20:54:49 +0000
Message-ID: <76184.c764935861@nixpkgs.nixlore.dev>
In-Reply-To: <76184@nixpkgs.nixlore.dev>
References: <76184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76184#issuecomment-764935861
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see the problem: The `mkAliasOptionModule` code just tries to get the type from `options.services.picom.type`, which in this case doesn't exist, because `services.picom` isn't an option, it's just an attribute set of options.
