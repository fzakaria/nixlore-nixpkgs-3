From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Sun, 29 Mar 2015 18:59:35 +0000
Message-ID: <6955.c87455336@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-87455336
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson thanks for so much debugging info. Would be easy to have a reproducible git checkout, but I think following should help:

Change the line `buildInputs = [ ../foo ];` to `buildInputs = [ (import ../foo) ];`
