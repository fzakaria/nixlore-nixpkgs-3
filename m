From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livestreamer: version 1.8.0
Date: Mon, 28 Apr 2014 08:54:30 +0000
Message-ID: <2432.c41536090@nixpkgs.nixlore.dev>
In-Reply-To: <2432@nixpkgs.nixlore.dev>
References: <2432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2432#issuecomment-41536090
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to set PYTHONPATH, `buildPythonPackage` does that for you. You do need to set `PATH` with `${rtmpdump}/bin`. For `wrapProgram` to work, you need to specify `makeWrapper` as `buildInput`.

No docs, sadly :-(
