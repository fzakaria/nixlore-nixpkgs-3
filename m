From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Fri, 29 Mar 2019 18:07:24 +0000
Message-ID: <58542.c478096401@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478096401
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, adding `notebook` to build inputs seems like the best practical solution, yes. Probably not much harm to include it there even if it's not always strictly necessary.

I tested and it indeed fixes the issue and now Jupyter Hub is running fine.

About the alternative, if I understand correctly, the dependency of `notebook` seems orthogonal to the question of whether Hub is used as an application or a library. People could use it as an application without running the notebook servers locally.
