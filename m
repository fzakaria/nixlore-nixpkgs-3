From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sun, 11 Mar 2018 10:54:32 +0000
Message-ID: <36266.c372106206@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-372106206
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, because you import `<nixpkgs>`. Instead, you can pin it, with `fetchTarball` or `fetchGit`.

A nice improvement would be a script/option that pins `<nixpkgs>` with its current value, although a generic solution for that is not possible.

Edit:

As an example of something that is fully reproducible, using `fetchTarball`, see [my thesis](https://github.com/FRidh/phd_thesis).
