From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Mon, 26 Aug 2019 19:40:29 +0000
Message-ID: <65026.c525001189@nixpkgs.nixlore.dev>
In-Reply-To: <65026@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#issuecomment-525001189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> On a similar note I have a devious plan for "multiple" python versions.
> 
> > Python only allows one version of each package at a time (whatever is found in the python path first). What if a tool was written to rewrite import statements for a given package? For example import numpy -> import ab12abc45_numpy_1_16 for example. This would allow there to be many versions of numpy being used in the same environment.
> 
> This would allow multiple versions of a packages grin. i would like to see what would happen with a tool like this.

I'm assuming it would be a lot of complexity and hair-pulling in constructing a dependency house of cards.

However, if successful, i think it would be really convenient to use when there's mutually exclusive version bounds in the same closure.
