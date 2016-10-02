From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sun, 02 Oct 2016 23:49:17 +0000
Message-ID: <19180.c251004644@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-251004644
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `builtins.filterSource`, something like this should do, I think:

```
  gemdir' = builtins.filterSource
    (path: type: let bname = baseNameOf path; in
      bname == "Gemfile" ||
      bname == "Gemfile.lock" ||
      bname == "gemset.nix")
    gemdir
```
