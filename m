From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedNativeBuildInputs does not propagate
Date: Tue, 23 Jul 2019 20:40:26 +0000
Message-ID: <64992.c514375230@nixpkgs.nixlore.dev>
In-Reply-To: <64992@nixpkgs.nixlore.dev>
References: <64992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64992#issuecomment-514375230
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propogated native build inputs only works if your dependency is in `buildinputs`, `depsHostHost` or `depTargetTarget`. Otherwise we have two `-1` offset which sum to a negative `-2` offset so the transitive dependency is "out of bounds".
