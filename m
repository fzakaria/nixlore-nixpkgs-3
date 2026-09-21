From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gh-teacher, gh-student: init at 1.47.0
Date: Mon, 21 Sep 2026 04:34:53 +0000
Message-ID: <561754.rc4059283497@nixpkgs.nixlore.dev>
In-Reply-To: <561754.patch.7cb1dd9a4926@nixpkgs.nixlore.dev>
References: <561754@nixpkgs.nixlore.dev> <561754.patch.7cb1dd9a4926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561754#discussion_r4059283497
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921043453.LRx2Rq5HZFDiWgxIU2yRy_U7b3uB2PBjDJxEG7cAmUs@z>

> diff --git a/pkgs/by-name/gh/gh-student/package.nix b/pkgs/by-name/gh/gh-student/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # The foundation50/gh-student repo only carries the release artifacts; the
> +  # source lives in the classroom50 monorepo under cli/gh-student.
> +  src = fetchFromGitHub {
> +    owner = "foundation50";
> +    repo = "classroom50";
> +    tag = "cli-v${finalAttrs.version}";
> +    hash = "sha256-tHv8jgzp6oFbUMpiFQR6iKnuN0/Vq+CGdTLrvGx5xkU=";
> +  };

If these are the same, you can do this.

```suggestion
  inherit (gh-teacher) version src;

  __structuredAttrs = true;
```
