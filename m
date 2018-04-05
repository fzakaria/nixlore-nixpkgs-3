From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update my packages
Date: Thu, 05 Apr 2018 12:34:22 +0000
Message-ID: <38456.c378920353@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456#issuecomment-378920353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several problems with the current situation:
- `httplib2` and `uritemplate` aren't dependencies of `fava`: https://github.com/beancount/fava/blob/v1.7/setup.py#L33
- `google-api-python-client` should be updated to the latest version so that it works with newer `uritemplate` versions
- `beancount` is currently not in `pythonPackages` even though it is also used as a library. It should be moved to `pythonPackages` and a global alias should be added using [`toPythonApplication`](https://github.com/NixOS/nixpkgs/pull/36252)
