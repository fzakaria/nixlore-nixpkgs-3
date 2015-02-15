From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 19:32:29 +0000
Message-ID: <6342.c74432567@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74432567
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the propagatedBuildInputs issue, that may be due to incorrect/incomplete documentation. It works like documented for perl, python and other other interpreted languages, but not for compiled languages, AFAIK. So just change propagatedBuildInputs to buildInputs.

I guess it's wrapProgram that lacks some error checking and silently fails. It should be `--prefix PATH : $prog/bin`. Mind the ':' with surrounding spaces.
