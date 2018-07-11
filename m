From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Wed, 11 Jul 2018 17:07:57 +0000
Message-ID: <43074.c404243334@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#issuecomment-404243334
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of being able to wrap a single command, I think it would be nice to have instead a mapping 
```
executables = {
  "/bin/a" = ["--add-flags ${phar}"];
  "bin/* = ["--add-flags ${phar}"];
  };
}
```
and with the possibility of using glob to apply wrapper arguments to a selection of executables.
