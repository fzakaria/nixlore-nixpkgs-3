From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops not installing because pyjwt tests fail
Date: Sat, 07 Jan 2017 16:30:27 +0000
Message-ID: <21730.c271093696@nixpkgs.nixlore.dev>
In-Reply-To: <21730@nixpkgs.nixlore.dev>
References: <21730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21730#issuecomment-271093696
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the `pycrypto` dependency and replaced it with `cryptography` which is what upstream recommends. Indeed, it seems they were relying on something internal which is likely why the dummy didn't work. `nixops` builds again with 969651aacaf79c96527931918dc3c6f6f6ba94ff
