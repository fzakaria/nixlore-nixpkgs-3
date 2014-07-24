From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix runtime dependencies for virtualenvwrapper
Date: Thu, 24 Jul 2014 22:19:44 +0000
Message-ID: <3365.c50086125@nixpkgs.nixlore.dev>
In-Reply-To: <3365@nixpkgs.nixlore.dev>
References: <3365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3365#issuecomment-50086125
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes effectively for non-compiled languages propagated build inputs results in runtime dependencies somehow. If it works for you it's ok.

propagatedBuildInputs is what it says, it adds those derivation to the buildInputs of the dependant derivation. X has buildInputs = [ virtualenvwrapper ], in the end it will be like [ virtualenvwrapper ] ++ virtualenvwrapper.propagatedBuildInputs.
