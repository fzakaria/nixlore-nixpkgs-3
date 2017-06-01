From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub not supporting tag as rev when fetching submodules
Date: Thu, 01 Jun 2017 17:02:29 +0000
Message-ID: <26302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26302
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`fetchFromGitHub` doesn't support tags as `rev` when `fetchSubmodules=true`. The following doesn't work, I get "Bad commit hash or bad reference" error:

```
version = "2.0.2";
src = fetchFromGitHub {
    owner = "jangernert";
    repo = "FeedReader";
    rev = "v${version}";
    sha256 = "1jhhbkgknnv4smj5imvflsk9fmr2kgqgcxr967ih1gq1dyh4pii8";
    fetchSubmodules = true;
};
```

If I don't fetch submodules, it works:
```
src = fetchFromGitHub {
    owner = "jangernert";
    repo = "FeedReader";
    rev = "v${version}";
    sha256 = "1jhhbkgknnv4smj5imvflsk9fmr2kgqgcxr967ih1gq1dyh4pii8";
};
```

Or if I put commit hash into `rev` field, it works:
```
src = fetchFromGitHub {
    owner = "jangernert";
    repo = "FeedReader";
    rev = "c65573befe9faed5bed92359ceaa2cdf033e4e13";
    sha256 = "1jhhbkgknnv4smj5imvflsk9fmr2kgqgcxr967ih1gq1dyh4pii8";
    fetchSubmodules = true;
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26302
