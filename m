From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j permissions fail on config, log, and data directories
Date: Wed, 04 Oct 2023 08:12:17 +0000
Message-ID: <21688.c1746361743@nixpkgs.nixlore.dev>
In-Reply-To: <21688@nixpkgs.nixlore.dev>
References: <21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21688#issuecomment-1746361743
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See this line:

> org.neo4j.server.startup.BootFailureException: Unexpected error while starting. Aborting. FileSystemException : /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/run/neo4j.pid: Read-only file system

As well as all paths after "Directories in use:". They point to the nix store, which can't be writable. Please open a new issue for this problem.
