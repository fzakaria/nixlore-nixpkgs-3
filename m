From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Sun, 27 Oct 2019 15:18:19 +0000
Message-ID: <66516.c546704099@nixpkgs.nixlore.dev>
In-Reply-To: <66516@nixpkgs.nixlore.dev>
References: <66516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516#issuecomment-546704099
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @mmahut and @jb55, please take another look!

> Looks like ckcc-protocol requires python 3.6+, please use something like disabled = ! isPy3k; in the package.

I added the following to ckcc-protocol package, using other Python packages as a reference:

```
disabled = ! pythonAtLeast "3.6";
```

I've also bumped the package version to 0.8.0, which was published between the time I sent this PR out and at time of writing.
