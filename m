From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically link executables for haskell packages by default
Date: Mon, 18 Sep 2017 11:15:53 +0000
Message-ID: <29011.c330190347@nixpkgs.nixlore.dev>
In-Reply-To: <29011@nixpkgs.nixlore.dev>
References: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011#issuecomment-330190347
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My argument about 300 dependencies comes from experience that you quickly depend on `lens`, etc and without any effort you have 100 deps. Then those just double doing anything web related.

Usually one wouldn't have more than a couple haskell executables on server - in most common sense.

Stack for example does the same: dynamic linking for libraries (to support TH) and static for executables (so they are relocatable on their own).

Another reason to try this is to fix packages closure like https://github.com/NixOS/nixpkgs/issues/29011
