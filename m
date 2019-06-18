From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: 1.1.106 -> 1.1.108
Date: Tue, 18 Jun 2019 17:46:53 +0000
Message-ID: <63458.c503240754@nixpkgs.nixlore.dev>
In-Reply-To: <63458@nixpkgs.nixlore.dev>
References: <63458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63458#issuecomment-503240754
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] reviewed the diff and commit messages
- [X] made sure ofBorg build succeeded for most of the platforms (darwin is stuck)
- [X] run nix-review without any failures

```
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/jon/.cache/nix-review/pr-63458/build.nix
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/63458
1 package were build:
vulkan-headers
```

I don't think nix-review is picking everything up correctly, trying to build `vulkan-tools` fails with version mismatch.
