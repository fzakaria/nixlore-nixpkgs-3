From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Mon, 10 Feb 2020 15:47:53 +0000
Message-ID: <75527.c584187640@nixpkgs.nixlore.dev>
In-Reply-To: <75527@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#issuecomment-584187640
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing onto master (0e6ceb8 as of writing) the build for graphql-engine fails:
```
Building library for graphql-engine-1.0.0..
...
[ 54 of 145] Compiling Hasura.HTTP      ( src-lib/Hasura/HTTP.hs, dist/build/Hasura/HTTP.o )
[ 55 of 145] Compiling Hasura.Server.CheckUpdates ( src-lib/Hasura/Server/CheckUpdates.hs, dist/build/Hasura/Server/CheckUpdates.o )
[ 56 of 145] Compiling Network.URI.Extended ( src-lib/Network/URI/Extended.hs, dist/build/Network/URI/Extended.o )

src-lib/Network/URI/Extended.hs:29:10: error:
    Duplicate instance declarations:
      instance Lift URI
        -- Defined at src-lib/Network/URI/Extended.hs:29:10
      instance [safe] Lift URI -- Defined in ‘Network.URI’
   |
29 | instance Lift URI
   |          ^^^^^^^^

builder for '/nix/store/5hb8n3ybiaffr0wjs17j4nilkasg3qqi-graphql-engine-1.0.0.drv' failed with exit code 1
```
I was able to build and run (on your branch) before rebasing successfully.
