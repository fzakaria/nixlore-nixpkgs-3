From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub not supporting tag as rev when fetching submodules
Date: Thu, 01 Jun 2017 17:32:24 +0000
Message-ID: <26302.c305564533@nixpkgs.nixlore.dev>
In-Reply-To: <26302@nixpkgs.nixlore.dev>
References: <26302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26302#issuecomment-305564533
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use it like that, I get error:

`error: invalid character ‘/’ in name ‘FeedReader-refs/tags/v2.0.2-src’`

```
name = "feedreader-${version}";
version = "2.0.2";
src = fetchFromGitHub {
  owner = "jangernert";
  repo = "FeedReader";
  rev = "refs/tags/v${version}";
  sha256 = "1jhhbkgknnv4smj5imvflsk9fmr2kgqgcxr967ih1gq1dyh4pii8";
  fetchSubmodules = true;
};
```

Am I still doing something wrong or could you reopen if there's an issue?
