From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termdown: 1.15.0 -> 1.16.0
Date: Tue, 10 Mar 2020 10:49:17 +0000
Message-ID: <65408.c597022086@nixpkgs.nixlore.dev>
In-Reply-To: <65408@nixpkgs.nixlore.dev>
References: <65408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65408#issuecomment-597022086
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried installing `termdown` via `nix-shell -p termdown`, the following bug occurred when executing `termdown`:

```
ImportError: No module named pkg_resources
```

Thus, it seems `python3Packages.setuputils` is missing (on my machine). Could you add it in the `default.nix`'s `propagatedBuildInputs` or is there good reason not to include it?

(I am not proficient enough to do the PR right now, sorry.)
