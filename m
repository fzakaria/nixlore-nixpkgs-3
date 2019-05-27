From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Mon, 27 May 2019 06:16:54 +0000
Message-ID: <61606.c496091697@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#issuecomment-496091697
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto ~17 packages rely on `jsonschema`, although I'm not sure how many specify a version. I know that `aws-sam-translator` and `cfn-lint` rely on 2.6, but haven't checked any others. I tried having two versions, but get the following error when trying to build:

```
Found duplicated packages in closure for dependency 'jsonschema': 
  jsonschema 3.0.1 (/nix/store/di3bkdy954ngkpwnnxi2cqwdwvqh76rj-python3.7-jsonschema-3.0.1/lib/python3.7/site-packages)
  jsonschema 2.6.0 (/nix/store/5z3pax2qlzqyy4xbx0wn0yc3gdv1kpil-python3.7-jsonschema-2.6.0/lib/python3.7/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
