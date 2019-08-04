From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update jupyter
Date: Sun, 04 Aug 2019 02:37:48 +0000
Message-ID: <65824.c517968911@nixpkgs.nixlore.dev>
In-Reply-To: <65824@nixpkgs.nixlore.dev>
References: <65824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65824#issuecomment-517968911
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer 
I think you are thinking of a scenario that is a bit pessimistic. Indeed, a naive addition of `jsonschema_3` to jupyterlab dependencies might break its combination with some other packages, but that is only few. I have not reviewed all the list of those, but I already can tell that nobody probably wants to use `snakemake` or `poetry` in the same environment where they run `jupyterlab` from. If the issue becomes more pressing we can probably opt to patch the relevant import to use the direct path to `jsonschema_3` instead of leaking it to the shared environment.
