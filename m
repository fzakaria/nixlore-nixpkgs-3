From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Thu, 21 Dec 2017 22:55:04 +0000
Message-ID: <19741.c353478333@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-353478333
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure:

* `destFileName`: https://github.com/apache/hadoop/search?q=destFileName
* `outputDirectory`: https://github.com/apache/hadoop/search?q=outputDirectory

However, I was wrong about these options: my understanding was that such artifcats are fetched straight from Maven and mutate name of the artifact inside the local repo, while actually they are just copies.

It's down to remote repositories, then. I think there is an ephemeral `_remote.repositories` file that could be used to determine which repository should be used.
