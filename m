From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 14 May 2018 10:17:07 +0000
Message-ID: <39482.c388768023@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-388768023
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding those packages contain a `node_modules` folder that could be reused:

```
$ nix-shell -p nodePackages.npm2nix
$ find /nix/store/db20hhi3iykh6inf81in1cdima4dkh4c-node-npm2nix-5.12.0/lib/node_modules/npm2nix/
```

In that case it would only need to be symlinked to the build directory.
