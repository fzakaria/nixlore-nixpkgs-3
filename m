From: "cyrbon" <cyrbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add pylongecity
Date: Tue, 10 May 2016 17:30:49 +0000
Message-ID: <15358.c218231196@nixpkgs.nixlore.dev>
In-Reply-To: <15358@nixpkgs.nixlore.dev>
References: <15358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15358#issuecomment-218231196
X-GitHub-Login: cyrbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
It refused to work with `doCheck=true`, because the joblib's cache idirectory is at home. During testing I think it tries to to create /homeless-shelter and, at least on nix standalone, it fails because it has no permission to do so (access to `/`).

It should be pretty stable for things it's supposed to do and I don't plan to add features to it, at least, for a while. I'm mostly putting it on pypi and nixpkgs if anybody else might want to install it and use it, so being able to pull it from nixpkgs will make life simpler for them. I should update readme not to make it sound more unstable than it really is.

Perhaps, you're right and I should make it available as a nix expression. I hope it will be simple for other people to use, if somebody will ever want to use the package. I'll experiment a little with this to see how easy commands will look in the end. Thanks for suggestions!
