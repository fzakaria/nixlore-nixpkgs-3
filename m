From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prevo: init at 0.2
Date: Sat, 02 May 2020 00:15:45 +0000
Message-ID: <85040.c622619376@nixpkgs.nixlore.dev>
In-Reply-To: <85040@nixpkgs.nixlore.dev>
References: <85040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85040#issuecomment-622619376
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether me implementing this as three packages is the right approach:
- package `prevo-tools` provides
  - the executable `prevodb` to pre-process the dictionary data
  - the executable `prevo` to query the dictionary (requiring the pre-processed data)

  They're build from the same source code repo and have a relation similar to the one between `updatedb` and `locate`.
- package `prevo-data` provides the pre-processed dictionary data (using `prevodb` from `prevo-tools` at build-time)
- package `prevo` links the other two packages together, so that the `prevo` command will use the data from `prevo-data` by default. (Can be overridden by a command line option.)
