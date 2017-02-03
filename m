From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joblib: Fix tests in python3.5
Date: Fri, 03 Feb 2017 15:27:59 +0000
Message-ID: <22402.c277276514@nixpkgs.nixlore.dev>
In-Reply-To: <22402@nixpkgs.nixlore.dev>
References: <22402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22402#issuecomment-277276514
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks - I added a comment. I tried 20 different variants of `NOSE_EXCLUDE` without success, including an export, and an explicit run as below:

```
      NOSE_EXCLUDE=test_parallel_with_interactively_defined_functions,test_nested_parallel_warnings nosetests
```

which fails for different reasons. I'm not sure it's worth spending a lot of time on this, these kind of tests often start working again a few releases down the line.
