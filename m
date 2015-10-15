From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv (breaking texlive): allow very big lists to be passed
Date: Thu, 15 Oct 2015 11:43:46 +0000
Message-ID: <9757.c148362942@nixpkgs.nixlore.dev>
In-Reply-To: <9757@nixpkgs.nixlore.dev>
References: <9757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9757#issuecomment-148362942
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've went ahead and implemented passing `paths` and `postBuild` as files (note that I don't know Perl at all, so my fix can be unidiomatic or ugly!) at https://github.com/abbradar/nixpkgs/commit/5a15be43a02577eb6c617bf85188497709e0f6c2 . We now have a problem with `sed` argument list being too long in your `postBuild`.
