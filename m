From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: indicate whether a derivation provides a Python module
Date: Sat, 21 Oct 2017 09:25:19 +0000
Message-ID: <30606.c338378092@nixpkgs.nixlore.dev>
In-Reply-To: <30606@nixpkgs.nixlore.dev>
References: <30606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30606#issuecomment-338378092
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to clean up some space and disable some packages that were too long to recompile but finally ended up ok. It fixed the problem for me (1st version of the PR, you 've pushed a new version since then but I can't recompile on every push sry xD).
`Also, non-python dependencies should not be added to PYTHONPATH.`
couldn't buildInputs identify python packages via checking for isPython in the atttSet ? 
Not sure what to do but  ditching (i.e., automate the generation) pythonPath for buildInputs would make packaging easier.
