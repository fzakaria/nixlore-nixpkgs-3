From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: support Conda package manager
Date: Wed, 31 May 2017 06:45:13 +0000
Message-ID: <26245.c305099593@nixpkgs.nixlore.dev>
In-Reply-To: <26245@nixpkgs.nixlore.dev>
References: <26245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26245#issuecomment-305099593
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am correct the tricky part is here that you need those env variables set even when just using a conda env, am I right? And you can't create a wrapper because all the scripts that are provided by conda as well as your envs would have to be wrapped then. If you do not need those env variables during runtime, then you could just install (e.g. with `nix-env -i`) this user env. That's at least how it works with Steam if I am correct. 

Also possibly interesting: https://conda.io/docs/using/envs.html#saved-environment-variables

@abbradar , any suggestions?
