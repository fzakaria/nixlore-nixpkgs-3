From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localstack: init at 0.9.6
Date: Mon, 15 Jul 2019 05:35:50 +0000
Message-ID: <64760.r261636134@nixpkgs.nixlore.dev>
In-Reply-To: <64760@nixpkgs.nixlore.dev>
References: <64760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64760#pullrequestreview-261636134
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If some of the packages have very specific version needs, I would first:
 - see if the package is following a version scheme such as semver so that you can widen the allowable range to include what the latest is.
 - if it's mutually exclusive (such as a different major version with breaking changes), then I would bring in the whole nix expression under that directory. 
    - E.g you need pyyaml 3.13, then there would be a `python-modules/awscli/pyyaml_3.nix` that would include the expression to make that package.
  - Or if the package is commonly used at a previous version such as pytest_4, then just add it to the top level with the version (E.g pytest_4)

pinning a lot of specific versions will make it really hard to maintain
