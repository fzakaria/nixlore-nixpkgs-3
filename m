From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: init at miniconda 4.3.11
Date: Wed, 07 Jun 2017 10:48:30 +0000
Message-ID: <26443.c306759405@nixpkgs.nixlore.dev>
In-Reply-To: <26443@nixpkgs.nixlore.dev>
References: <26443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26443#issuecomment-306759405
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus 

> Strange enough, trying to run anaconda-navigator fails unless I set USER env var. Could we add this one to the environment ?

Maybe we can just passthru the current environment somehow? I suppose this issue didn't exist when using `nix-shell`.

@jluttine what I mean is to indeed add all installers. However, there would be a separate derivation for each and so we keep the name `conda-install` for each of them.

> That is, I would keep the default path ~/.conda, the command load-conda-shell and the package name conda as such.

Definitely
