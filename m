From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: procps-ng 3.3.13 source changed?
Date: Thu, 19 Apr 2018 17:54:16 +0000
Message-ID: <39154.c382825267@nixpkgs.nixlore.dev>
In-Reply-To: <39154@nixpkgs.nixlore.dev>
References: <39154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39154#issuecomment-382825267
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

Here's our definition for `fetchFromGitLab`:

```nix
  # gitlab example
  fetchFromGitLab = {
    owner, repo, rev, name ? "source",
    ... # For hash agility
  }@args: fetchzip ({
    inherit name;
    url = "https://gitlab.com/${owner}/${repo}/repository/archive.tar.gz?ref=${rev}";
    meta.homepage = "https://gitlab.com/${owner}/${repo}/";
  } // removeAttrs args [ "owner" "repo" "rev" ]) // { inherit rev; };
```

Interesting bits are:

* `ref=${rev}`
* procps-ng sets `ref` (as it should, since version tags are not revisions!) which AFAICT our `fetchFromGitLab` .. happily ignores? :(
