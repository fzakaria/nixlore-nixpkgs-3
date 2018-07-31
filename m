From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix commands randomly giving "error: opening file '[': No such file or directory"
Date: Tue, 31 Jul 2018 10:12:46 +0000
Message-ID: <43796.c409169434@nixpkgs.nixlore.dev>
In-Reply-To: <43796@nixpkgs.nixlore.dev>
References: <43796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43796#issuecomment-409169434
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mightybyte `set -vx` is a debugging tool that helps to locate the error. It may well be possible the the culprit is not in the activation script. `set -vx` gives you a trace of recently executed commands in order to spot the error site. A next try could be to instrument other scripts. 

@Ericson2314 Is it possible for you to drill down further? I am still not able to reproduce the error, so the detective work should be performed by the people who can.

buildEnv is not a likely candidate since it consists only of Nix and Perl code - no shell involved.
