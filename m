From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: various commands broken by .py wrapping
Date: Fri, 19 May 2017 11:23:03 +0000
Message-ID: <24263.c302677702@nixpkgs.nixlore.dev>
In-Reply-To: <24263@nixpkgs.nixlore.dev>
References: <24263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24263#issuecomment-302677702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we need to do to solve this is implement the proposal I wrote at https://gist.github.com/FRidh/c3e974e34eac738405af699786b462d5.

In short:
1. all executable Python programs will be injected with a piece of code that checks an env variable for its name
2. Programs in `/bin` are also wrapped, setting `NIX_PYTHONPATH` and `NIX_SCRIPT_NAME`. That way, the programs in `/bin` work fine. They can import modules located elsewhere. They can also run scripts situated outside of `/bin` because those are not wrapped anymore and because those inherit `NIX_PYTHONPATH` from their caller. See https://github.com/NixOS/nixpkgs/issues/24525
