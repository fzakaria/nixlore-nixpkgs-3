From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Description of localSystem is not helpful
Date: Mon, 05 Nov 2018 17:25:52 +0000
Message-ID: <49510.c435960511@nixpkgs.nixlore.dev>
In-Reply-To: <49510@nixpkgs.nixlore.dev>
References: <49510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49510#issuecomment-435960511
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @matthewbauer. I totally screwed up target and host there. Should have been
 * `nixpkgs.system`: run
 * `nixpkgs.buildSystem`: build

in shlevy terminology.
My reason for going with for plain `nixpkgs.system` is that it is the only `system` that NixOS modules should have to care about. That it's backward compatible also helps a bit.
Being backwards compatible also means we can have simple defaults that make sense, which is currently a problem.
I think we should move this discussion to #36217, #49765 or a new issue, because this issue is supposed to be just about documentation.
